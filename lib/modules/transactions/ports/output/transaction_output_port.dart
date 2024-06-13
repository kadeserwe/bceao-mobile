import '../../domain/models/transaction.dart';
import '../../domain/models/transaction_confirm_command.dart';
import '../../domain/models/transaction_liste.dart';
import '../../domain/models/transaction_send_command.dart';

/// Interagir avec le système de sauvegarde des transactions
abstract class TransactionOutputPort {
  //

  /// Lister les transactions
  Future<Stream<List<Transaction>>> list({
    int? page,
    int? limit,
    String? sortBy,
    String? fields,
    required String compte,
    String? sens,
    String? dateOperation,
    String? categorie,
  });

  /// Rechercher des transactions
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
  Future<Transaction> initiate(TransactionSendCommand command);

  /// Confirmer une transaction
  Future<Stream<Transaction>> confirm(TransactionConfirmCommand command);

  /// Enregistrer une transaction
  Future<void> update(Transaction transaction);
}
