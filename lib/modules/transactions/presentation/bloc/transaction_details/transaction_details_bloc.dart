import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logger/logger.dart';

import '../../../domain/models/transaction.dart';
import '../../../ports/input/transaction_input_port.dart';
import 'transaction_details_event.dart';
import 'transaction_details_state.dart';

class TransactionDetailsBloc
    extends Bloc<TransactionDetailsEvent, TransactionDetailsState> {
  //
  final logger = Logger();

  //
  final TransactionInputPort transactionInputPort;
  final Transaction transaction;

  TransactionDetailsBloc(this.transactionInputPort, this.transaction)
      : super(TransactionDetailsLoadingState(transaction)) {
    // on<RecuperationTransactionDetailsEvent>(
    //     _onRecuperationTransactionDetailsEvent);

    // on<ChargerTicketDeCaisseEvent>(_onChargerTicketDeCaisseEvent);

    // on<ChangerCategorieEvent>(_onChangerCategorieEvent);
    // on<SupprimerTicketDeCaisseEvent>(_onSupprimerTicketDeCaisseEvent);
  }

  // void _onRecuperationTransactionDetailsEvent(
  //   RecuperationTransactionDetailsEvent event,
  //   Emitter<TransactionDetailsState> emit,
  // ) async {
  //   try {
  //     emit(TransactionDetailsLoadingState());
  //     Transaction transaction =
  //     await transactionInputPort.getTransactionLocally(event.transactionId);
  //     emit(TransactionDetailsSuccessState(transaction));
  //   } catch (e) {
  //     emit(TransactionDetailsErrorState(e.toString()));
  //   }
  // }

  // void _onChargerTicketDeCaisseEvent(
  //   ChargerTicketDeCaisseEvent event,
  //   Emitter<TransactionDetailsState> emit,
  // ) async {
  //   try {
  //     String? imagePath =
  //    await transactionInputPort.saveTicketDeCaisseToDevice(
  //         file: File(event.filePath), transactionId: event.transactionId);
  //     if (imagePath == null) {
  //       emit(LoadTicketErrorState("Erreur pendant le chargement du ticket"));
  //     } else {
  //       emit(LoadTicketSuccessState(imagePath));
  //     }
  //   } catch (e) {
  //     emit(LoadTicketErrorState("Erreur pendant le chargement du ticket"));
  //   }
  // }

  // void _onChangerCategorieEvent(
  //   ChangerCategorieEvent event,
  //   Emitter<TransactionDetailsState> emit,
  // ) async {
  //   try {
  //     await transactionInputPort.saveCategorieToTransaction(
  //         categorie: event.categorie, transactionId: event.transactionId);
  //     emit(AddCategorieSuccessState(event.categorie));
  //   } catch (e) {
  //     emit(AddCategorieErrorState(
  //         "Erreur pendant la mise a jour de la catégorie"));
  //   }
  // }

  // void _onSupprimerTicketDeCaisseEvent(
  //   SupprimerTicketDeCaisseEvent event,
  //   Emitter<TransactionDetailsState> emit,
  // ) async {
  //   try {
  //     await transactionInputPort.deleteTicketDeCaisseFromDevice(
  //         transactionId: event.transactionId);
  //     emit(DeleteTicketSuccessState());
  //   } catch (e) {
  //     emit(DeleteTicketErrorState(
  //         "Erreur pendant la mise a jour de la catégorie"));
  //   }
  // }
}
