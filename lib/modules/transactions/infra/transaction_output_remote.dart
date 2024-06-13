import 'dart:async';
import 'dart:convert';

import 'package:flutter_client_sse/constants/sse_request_type_enum.dart';
import 'package:flutter_client_sse/flutter_client_sse.dart';
import 'package:logger/logger.dart';

import '../../../core/api.dart';
import '../../../core/env.dart';
import '../domain/models/transaction.dart';
import '../domain/models/transaction_confirm_command.dart';
import '../domain/models/transaction_liste.dart';
import '../domain/models/transaction_send_command.dart';
import '../domain/models/transaction_send_response.dart';

/// Online repository
class TransactionOutputRemote {
  ///
  TransactionOutputRemote();

  ///
  final logger = Logger();

  /// Lister les transactions
  Future<TransactionListe> list({
    required String compte,
    int? page,
    int? limit,
    String? sortBy,
    String? fields,
    String? sens,
    String? dateOperation,
    String? categorie,
  }) async {
    final Map<String, dynamic> queryParameters = {
      if (page != null) 'page': page,
      if (limit != null) 'limit': limit,
      if (sortBy != null) 'sortBy': sortBy,
      if (fields != null) 'fields': fields,
      if (sens != null) 'sens': sens,
      if (dateOperation != null) 'dateOperation': dateOperation,
      if (categorie != null) 'categorie': categorie,
    };

    final ApiResponse response = await Api.get(
      '/transferts/$compte',
      queryParameters: queryParameters,
    );

    return TransactionListe.fromJson(response.data);
  }

  Future<Transaction> initiate(TransactionSendCommand command) async {
    // Send transfer
    final ApiResponse response = await Api.post(
      '/transferts',
      data: command.toJson(),
    );
    //
    return Transaction.fromJson(response.data);
  }

  Future<Stream<Transaction>> confirm(
    String endToEndId,
    TransactionConfirmCommand command,
  ) async {
    // Send transfer
    final ApiResponse response = await Api.put(
      '/transferts/$endToEndId',
      data: command.toJson(),
    );

    Transaction transaction = Transaction.fromJson(response.data);

    // GET REQUEST
    try {
      if (AppEnv.mode == "demo") {
        final controller = StreamController<Transaction>();
        Future.delayed(
          const Duration(seconds: 1),
          () {
            transaction.dateOperation = DateTime.now();
            transaction.statut = TransactionStatut.irrevocable;
            controller.add(transaction);
          },
        );
        return controller.stream;
      } //
      else {
        String? accessToken = await Api.secureStorage.read(key: "ACCESS_TOKEN");
        return SSEClient.subscribeToSSE(
            method: SSERequestType.GET,
            url: '${Api.url}/transferts/$endToEndId/reponses',
            header: {
              "Accept": "text/event-stream",
              "Cache-Control": "no-cache",
              "Authorization": "Bearer $accessToken"
            }).map(
          (event) {
            // transaction.dateOperation = event.data as
            // return TransactionSendResponse.fromJson(
            //   event.data as Map<String, dynamic>,
            // );
            logger.i("Received response => ${event.data}");
            if (event.data != null) {
              TransactionSendResponse ack =
                  TransactionSendResponse.fromJson(jsonDecode(event.data!));

              transaction.dateOperation = ack.dateIrrevocabilite;
              transaction.statut = TransactionStatut.values
                  .where((element) => element.name == ack.statut)
                  .first;
              transaction.statutRaison = ack.codeRejet;
            }
            return transaction;
          },
        );
      }
    } catch (e) {
      logger.e("Reception reponse erreur", error: e);
      return Stream.error(e);
    }
  }
}
