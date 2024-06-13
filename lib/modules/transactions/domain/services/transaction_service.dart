import '../../ports/input/transaction_input_port.dart';
import '../../ports/output/transaction_output_port.dart';
import '../models/transaction.dart';
import '../models/transaction_canal.dart';
import '../models/transaction_confirm_command.dart';
import '../models/transaction_liste.dart';
import '../models/transaction_send_command.dart';

class TransactionService implements TransactionInputPort {
  //
  final TransactionOutputPort transactionOutputPort;

  ///
  TransactionService(this.transactionOutputPort);

  @override
  Future<Stream<List<Transaction>>> recents({
    required int limit,
    required String compte,
  }) async {
    return await transactionOutputPort.list(
      compte: compte,
      limit: limit,
      sens: TransactionSens.debit.name,
    );
  }

  @override
  Future<TransactionListe> search({
    int? page,
    int? limit,
    String? sortBy,
    String? fields,
    required String compte,
    String? sens,
    String? dateOperation,
    String? categorie,
  }) {
    return transactionOutputPort.search(
      compte: compte,
      limit: limit,
      sortBy: sortBy,
      fields: fields,
      sens: sens,
      dateOperation: dateOperation,
      categorie: categorie,
    );
  }

  @override
  Future<Transaction> initiate(
    TransactionSendCommand command,
  ) async {
    // Définir le canal par défaut s'il n'est pas renseigné
    command.canal ??= TransactionCanal.defaultCanal.code;
    return await transactionOutputPort.initiate(command);
  }

  @override
  Future<Stream<Transaction>> confirm(TransactionConfirmCommand command) async {
    return await transactionOutputPort.confirm(command);
  }
}
