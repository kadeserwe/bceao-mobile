import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logger/logger.dart';

import '../../../../core/api.dart';
import '../../domain/exceptions/alias_retrieve_exception.dart';
import '../../domain/exceptions/invalid_otp_exception.dart';
import '../../domain/exceptions/not_available_exception.dart';
import '../../domain/models/alias.dart';
import '../../domain/models/alias_create_command.dart';
import '../../domain/models/alias_error.dart';
import '../../domain/models/alias_mbno_otp_command.dart';
import '../../domain/models/alias_type.dart';
import '../../ports/input/alias_input_port.dart';
import 'alias_event.dart';
import 'alias_state.dart';

class AliasBloc extends Bloc<AliasEvent, AliasState> {
  //
  final logger = Logger();

  //
  final AliasInputPort aliasInputPort;
  StreamSubscription? aliasStreamSubscription;

  /// ConfigLoadingState est l'état initial de l'app en cours de chargement
  AliasBloc(this.aliasInputPort) : super(const AliasInitialState()) {
    //
    /// Quand on demande la recupération de l'alias
    on<FetchAliasEvent>(_onFetchAliasEvent);

    /// Quand on demande la création d'un alias de type SHID
    on<CreateAliasSHIDEvent>(_onCreateAliasSHIDEvent);

    /// Quand on demande la création d'un alias de type SHID
    on<CreateAliasMBNOEvent>(_onCreateAliasMBNOEvent);

    /// Quand on demande la suppression d'un
    on<AliasDeleteEvent>(_onAliasDeleteEvent);

    /// Quand l'utilisateur saisit son numéro de téléphone
    /// et que le système tente de valider le format
    on<CreateAliasMBNOValidationEvent>(_onCreateAliasMBNOValidationEvent);

    /// Quand on envoi une de vérification à un numéro de téléphone
    on<AskPhoneNumberVerificationEvent>(_onAskPhoneNumberVerificationEvent);

    /// Quand on verifie le code de vérification envoyé à un numéro de téléphone
    on<CheckPhoneNumberVerificationEvent>(_onCheckPhoneNumberVerificationEvent);
  }

  /// Quand on demande l'alias de l'utilisateur connecte
  void _onFetchAliasEvent(
    FetchAliasEvent event,
    Emitter<AliasState> emit,
  ) async {
    try {
      Alias? alias = await aliasInputPort.recuperer(event.compte);
      emit(alias != null ? AliasExistState(alias) : AliasNotExistState());
    } on AliasRetrieveException catch (e) {
      if (e.error is ApiError) {
        emit(
            e.alias != null ? AliasExistState(e.alias!) : AliasNotExistState());
      } //
      else {
        // Erreur non gérée
        emit(AliasFetchErrorState(event.compte, AliasError.unknow));
      }
    }
  }

  // Suppression d'un alias
  void _onAliasDeleteEvent(
    AliasDeleteEvent event,
    Emitter<AliasState> emit,
  ) async {
    try {
      emit(AliasDeletingState());
      await aliasInputPort.supprimer(event.cle);
      emit(AliasNotExistState());
    } catch (e) {
      emit(AliasDeleteErrorState("Error"));
    }
  }

  /// Quand on demande la création d'un alias de type SHID
  void _onCreateAliasSHIDEvent(
    CreateAliasSHIDEvent event,
    Emitter<AliasState> emit,
  ) async {
    AliasCreateCommand aliasC = AliasCreateCommand(
      type: AliasType.shid,
      compte: event.compte,
    );
    emit(AliasCreatingState(aliasC));
    try {
      Alias alias = await aliasInputPort.creer(aliasC);
      emit(AliasExistState(alias));
    } //
    on ApiException catch (e) {
      if (e.error == ApiError.noInternetConnection) {
        emit(AliasCreationErrorState(AliasError.connection, aliasC));
      } //
      else if (e.error == ApiError.forbidden) {
        if (e.problem != null && e.problem!.object != null) {
          emit(AliasCreationErrorState(AliasError.aliasAlreadyExist, aliasC));
        } else {
          emit(AliasCreationErrorState(AliasError.limitError, aliasC));
        }
      } //
      else {
        logger.e('Erreur création SHID', error: e);
        emit(AliasCreationErrorState(AliasError.unknow, aliasC));
      }
    }
  }

  /// Quand on demande la création d'un alias de type MBNO
  void _onCreateAliasMBNOEvent(
    CreateAliasMBNOEvent event,
    Emitter<AliasState> emit,
  ) async {
    emit(AliasMBNOCreationState(AliasCreateCommand(
      type: AliasType.mbno,
      compte: event.compte,
    )));
  }

  /// Quand on fait la validation du numéro de téléphone utilisé
  void _onCreateAliasMBNOValidationEvent(
    CreateAliasMBNOValidationEvent event,
    Emitter<AliasState> emit,
  ) async {
    //
    AliasCreateCommand form = event.values;
    form.isValid();
    emit(AliasMBNOCreationState(form));
  }

  /// Quand le client finit d'entrez son numéro de téléphone
  /// et qu'il doit passer à l'étape de vérification
  void _onAskPhoneNumberVerificationEvent(
    AskPhoneNumberVerificationEvent event,
    Emitter<AliasState> emit,
  ) async {
    //
    emit(AliasMBNOVerificationState(event.values, [], null));
    await aliasInputPort.creer(AliasCreateCommand(
      type: AliasType.mbno,
      phoneNumber: event.values.phoneNumber!,
      compte: event.values.compte,
    ));
  }

  /// Quand on verifie le code de vérification envoyé à un numéro de téléphone
  void _onCheckPhoneNumberVerificationEvent(
    CheckPhoneNumberVerificationEvent event,
    Emitter<AliasState> emit,
  ) async {
    // Valeur du code PIN
    AliasMbnoOtpCommand otpCode = event.otpCode;
    if (otpCode.isValid()) {
      emit(AliasCreatingState(event.values));
      try {
        Alias alias = await aliasInputPort.confirmer(otpCode, event.values);
        emit(AliasExistState(alias));
      }
      // Alias déja pris réclamer?
      on AliasNotAvailableException {
        emit(AliasCreationErrorState(
            AliasError.aliasAlreadyExist, event.values));
      }
      // Code OTP invalid
      on AliasInvalidOtpException {
        emit(AliasMBNOVerificationState(
            event.values, otpCode.value, AliasError.invalidOtpCode));
      }
    }
    // Code invalid => user n'a pas fini de saisir
    else {
      emit(AliasMBNOVerificationState(event.values, otpCode.value, null));
    }
  }
}
