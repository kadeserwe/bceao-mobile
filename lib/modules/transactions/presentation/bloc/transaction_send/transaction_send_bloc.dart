import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import '../../../domain/models/transaction_send_command_alias.dart';

import '../../../../compte/ports/input/compte_input_port.dart';
import '../../../../security/domain/models/permission_type.dart';
import '../../../../security/ports/input/permission_input_port.dart';
import '../../../domain/models/participant.dart';
import '../../../domain/models/transaction.dart';
import '../../../domain/models/transaction_confirm_command.dart';
import '../../../domain/models/transaction_liste.dart';
import '../../../domain/models/transaction_send_command.dart';
import '../../../ports/input/participant_input_port.dart';
import '../../../ports/input/transaction_input_port.dart';
import 'transaction_send_event.dart';
import 'transaction_send_state.dart';

class TransactionSendBloc
    extends Bloc<TransactionSendEvent, TransactionSendState> {
  /// Service transaction
  final TransactionInputPort transactionsInputPort;

  /// Info compte solde
  final CompteInputPort compteInputPort;

  /// Pour obtenir la liste des participants
  final ParticipantInputPort participantInputPort;

  /// Pour demander des permissions
  final PermissionInputPort permissionInputPort;

  ///
  TransactionSendBloc(
    this.transactionsInputPort,
    this.compteInputPort,
    this.participantInputPort,
    this.permissionInputPort,
  ) : super(const TransactionSendInitialState()) {
    // Pour obtenir la liste des transferts récents
    on<TransactionSendListRecentsEvent>(_onTransactionSendListRecentsEvent);
    // Pour afficher le formulaire de transaction
    on<TransactionSendDisplayFormEvent>(_onTransactionSendDisplayFormEvent);
    // Pour vérifier l'état de validation du formulaire
    on<TransactionSendFormChangedEvent>(_onTransactionSendFormChangedEvent);
    // Pour initier la transaction
    on<TransactionSendInitiateEvent>(_onTransactionSendInitiateEvent);
    // Pour confirmer la transaction
    on<TransactionSendConfirmEvent>(_onTransactionSendConfirmEvent);
    // Pour rejeter la transaction
    on<TransactionSendRejectEvent>(_onTransactionSendRejectEvent);
    // A la reception d'une réponse
    on<TransactionSendResponseEvent>(_onTransactionSendResponseEvent);
  }

  /// Pour obtenir la liste des transferts récents
  void _onTransactionSendListRecentsEvent(
    TransactionSendListRecentsEvent event,
    Emitter<TransactionSendState> emit,
  ) async {
    // Récuperer la liste
    TransactionListe transactions = await transactionsInputPort.search(
      compte: event.compte,
      limit: 3,
      sens: TransactionSens.debit.name,
    );
    // Retourner la liste
    emit(TransactionSendInitialState(transactions: transactions));
  }

  /// Récupère les données de référence permettant d'effectuer des transferts
  void _onTransactionSendDisplayFormEvent(
    TransactionSendDisplayFormEvent event,
    Emitter<TransactionSendState> emit,
  ) async {
    emit(TransactionSendFormInputState(event.command));

    // Récupérer le solde
    TransactionSendCommand form = event.command;
    double? solde = await compteInputPort.getSolde(form.compte);
    form.solde = solde ?? 0.0;
    emit(TransactionSendFormInputState(form));

    // Recuperer liste des PSPs
    List<Participant> psps = await participantInputPort.list();
    emit(TransactionSendFormInputState(form, participants: psps));
  }

  /// A chaque fois que les données entrées changent, reactive form
  void _onTransactionSendFormChangedEvent(
    TransactionSendFormChangedEvent event,
    Emitter<TransactionSendState> emit,
  ) async {
    TransactionSendCommand form = event.command;
    form.isValid();
    // Si IBAN, determine participant
    if (form.iban != null &&
        form.iban!.isValid() &&
        state.participants != null) {
      Iterable<Participant> matches = state.participants!.where(
          (element) => element.codeBanque == form.iban!.value!.substring(4, 9));
      //
      if (matches.length == 1) {
        Participant psp = matches.first;
        form.pspCode = psp.codeMembre;
        form.pspPays = form.pspCode!.substring(0, 2);
        form.pspNom = psp.nomMembre;
      }
    }
    // Si Other e
    if (form.othr != null &&
        form.othr!.isValid() &&
        form.pspCode != null &&
        state.participants != null) {
      Iterable<Participant> matches = state.participants!
          .where((element) => element.codeMembre == form.pspCode);
      //
      if (matches.length == 1) {
        Participant psp = matches.first;
        form.pspNom = psp.nomMembre;
      }
    }
    emit(TransactionSendFormInputState(form, participants: state.participants));
  }

  /// Initier la transaction (Alias recherche, QR Code transfer, Verification)
  void _onTransactionSendInitiateEvent(
    TransactionSendInitiateEvent event,
    Emitter<TransactionSendState> emit,
  ) async {
    // Loading
    emit(TransactionSendFormVerificationLoadingState(event.command,
        participants: state.participants));

    // Récuperer position GPS
    Position? position;
    try {
      position = await _askPosition();
    } catch (e) {
      PermissionType permission = PermissionType.localisationGPS;
      // Check permissions
      if (await permissionInputPort.isPermissionServiceEnabled(
        permission,
      )) {
        bool granted = await permissionInputPort.grantPermission(permission);
        if (granted) {
          position = await _askPosition();
        }
      } //
      else {}
    }
    if (position != null) {
      // Ajouter la position dans les données du transfert
      event.command.latitude = position.latitude; // 14.7508962
      event.command.longitude = position.longitude; // -17.464383

      // Initier
      try {
        Transaction transaction = await transactionsInputPort.initiate(
          event.command,
        );

        // Afficher la page de demande de vérification
        emit(TransactionSendFormVerificationAskingState(
          event.command,
          transaction,
        ));
      } catch (e) {
        // Erreur de vérification : alias invalide ou autre
        event.command.alias!.error = TransactionSendCommandAliasError.notFound;
        emit(TransactionSendFormInputState(
          event.command,
          participants: state.participants,
        ));
      }
    } else {
      emit(TransactionSendFormInputState(event.command,
          participants: state.participants));
    }
  }

  // Confirmer le transfert
  void _onTransactionSendConfirmEvent(
    TransactionSendConfirmEvent event,
    Emitter<TransactionSendState> emit,
  ) async {
    Transaction transaction =
        (state as TransactionSendFormVerificationAskingState).transaction;

    // Loading
    emit(TransactionSendFormSendingState(
      event.command,
      participants: state.participants,
    ));

    // Initier
    Stream<Transaction> stream =
        await transactionsInputPort.confirm(TransactionConfirmCommand(
      endToendId: transaction.endToEndId,
      confirmationDate: DateTime.now().toIso8601String(),
      confirmationMethode: "Biometry",
    ));

    stream.listen(
      (trans) {
        add(TransactionSendResponseEvent(event.command, trans));
      },
    );
  }

  /// Losq'une réponse est reçue aprés envoie d'une transaction
  void _onTransactionSendResponseEvent(
    TransactionSendResponseEvent event,
    Emitter<TransactionSendState> emit,
  ) {
    Transaction transaction = event.transaction;
    if (transaction.statut == TransactionStatut.irrevocable) {
      emit(TransactionSendFormSuccessState(
        event.command,
        event.transaction,
        participants: state.participants,
      ));
    } else {
      emit(TransactionSendFormErrorState(
        event.command,
        event.transaction,
        participants: state.participants,
      ));
    }
  }

  /// Losque l'utilisateur demande à annuler le transfert
  void _onTransactionSendRejectEvent(
    TransactionSendRejectEvent event,
    Emitter<TransactionSendState> emit,
  ) async {
    // Retourner la liste
    emit(TransactionSendInitialState(transactions: state.transactions));
  }

  // Demander position GPS
  Future<Position> _askPosition() async {
    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }
}
