import '../../../core/storage.dart';
import '../../../shared/models/liste_meta.dart';
import '../domain/models/transaction.dart';
import '../domain/models/transaction_liste.dart';

class TransactionLocalHive {
  ///
  const TransactionLocalHive();

  ///
  static const String collectionId = "transactions";

  /// Lister les transactions à partir des données en local
  Future<TransactionListe> list({
    int? page,
    int? limit,
    String? sortBy,
    String? fields,
    required String compte,
    String? sens,
    String? dateOperation,
    String? categorie,
  }) async {
    //
    // Retrieve collection
    List<Transaction> transactions = await AppStorage.list<Transaction>(
      collectionId,
      (json) => Transaction.fromJson(json),
    );
    // Sort by the most recents
    transactions.sort((a, b) => b.dateOperation!.compareTo(a.dateOperation!));

    // Return nb items requested
    if (limit != null && limit < transactions.length) {
      List<Transaction> donnees = transactions.take(limit).toList();
      return TransactionListe(
        data: donnees,
        meta: ListeMeta(total: transactions.length, limit: limit),
      );
    } //
    else {
      return TransactionListe(
        data: transactions,
        meta: ListeMeta(
          total: transactions.length,
          limit: transactions.length,
        ),
      );
    }
  }

  /// Enregistre une transaction dans la base locale
  Future<void> save(Transaction transaction) async {
    await AppStorage.save(
      collectionId,
      transaction.endToEndId,
      transaction.toJson(),
    );
  }

  /// MAJ une transaction dans la base locale
  Future<void> patch(Transaction transaction) async {
    await AppStorage.patch(
      collectionId,
      transaction.endToEndId,
      transaction.toJson(),
    );
  }

  /// Ecoute sur les changements de la liste des transactions
  Future<Stream<List<Transaction>>> stream() async {
    return await AppStorage.streamList(
      collectionId,
      Transaction.fromJson,
    );
  }
}
