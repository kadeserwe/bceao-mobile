import '../../domain/models/transaction.dart';
import '../../domain/models/transaction_confirm_command.dart';
import '../../domain/models/transaction_liste.dart';
import '../../domain/models/transaction_send_command.dart';

/// Expose les services offerts dans la gestion des transactions
abstract class TransactionInputPort {
  //

  /// lister les transactions récentes
  Future<Stream<List<Transaction>>> recents({
    required int limit,
    required String compte,
  });

  /// Rechercher localement
  Future<TransactionListe> search({
    int? page,
    int? limit,
    String? sortBy,
    String? fields,
    required String compte,
    String? sens,
    String? dateOperation,
    String? categorie,
  });

  /// Initier une transaction
  Future<Transaction> initiate(
    TransactionSendCommand command,
  );

  /// Confirmer une transaction
  Future<Stream<Transaction>> confirm(
    TransactionConfirmCommand command,
  );
}
