import 'package:logger/logger.dart';

import '../domain/models/transaction.dart';
import '../domain/models/transaction_confirm_command.dart';
import '../domain/models/transaction_liste.dart';
import '../domain/models/transaction_send_command.dart';
import '../ports/output/transaction_output_port.dart';
import 'transaction_output_hive.dart';
import 'transaction_output_remote.dart';

/// Online repository
class TransactionOutputRepository implements TransactionOutputPort {
  ///
  TransactionOutputRepository();

  ///
  final logger = Logger();

  final TransactionOutputRemote repoRemote = TransactionOutputRemote();

  /// Pour enregistrer les données localement
  /// Si c'était une base firestore qui est utilisée et non une API
  /// On n'aurez pas besoin de gérer le mode Offline nous même
  final TransactionLocalHive repoLocal = const TransactionLocalHive();

  @override
  Future<Stream<List<Transaction>>> list({
    required String compte,
    int? page,
    int? limit,
    String? sortBy,
    String? fields,
    String? sens,
    String? dateOperation,
    String? categorie,
  }) async {
    // Fetch remote and update local
    _updateLocal(
      compte: compte,
      page: page,
      limit: limit,
      sortBy: sortBy,
      fields: fields,
      sens: sens,
      dateOperation: dateOperation,
      categorie: categorie,
    );
    // Stream local datas
    Stream<List<Transaction>> result = await repoLocal.stream();
    return result.map((transactions) {
      // Trier les transactions par dateOperation dans l'ordre descendant
      transactions.sort((a, b) => b.dateOperation!.compareTo(a.dateOperation!));
      // Utilisez la méthode take pour limiter le nombre d'éléments
      return transactions.take(limit ?? transactions.length).toList();
    });
  }

  /// Récupère les données à distance et MAJ la base locale
  void _updateLocal({
    required String compte,
    int? page,
    int? limit,
    String? sortBy,
    String? fields,
    String? sens,
    String? dateOperation,
    String? categorie,
  }) {
    repoRemote
        .list(
      compte: compte,
      page: page,
      limit: limit,
      sortBy: sortBy,
      fields: fields,
      sens: sens,
      dateOperation: dateOperation,
      categorie: categorie,
    )
        .then(
      (TransactionListe liste) {
        for (var tx in liste.data) {
          repoLocal.patch(tx);
        }
      },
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
    return repoLocal.list(
      compte: compte,
      page: page,
      limit: limit,
      sortBy: sortBy,
      fields: fields,
      sens: sens,
      dateOperation: dateOperation,
      categorie: categorie,
    );
  }

  @override
  Future<Transaction> initiate(TransactionSendCommand command) async {
    // Send transfer
    return await repoRemote.initiate(
      command,
    );
  }

  @override
  Future<Stream<Transaction>> confirm(
    TransactionConfirmCommand command,
  ) async {
    // Confirm transfer
    Stream<Transaction> result = await repoRemote.confirm(
      command.endToendId,
      command,
    );
    return result.map((event) {
      if (event.statut == TransactionStatut.irrevocable) {
        repoLocal.save(event);
      }
      return event;
    });
  }

  @override
  Future<void> update(Transaction transaction) {
    throw UnimplementedError();
  }
}
