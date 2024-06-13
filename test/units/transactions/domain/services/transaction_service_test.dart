import 'package:flutter_test/flutter_test.dart';
import 'package:pi_mobile_app/modules/transactions/domain/models/transaction.dart';
import 'package:pi_mobile_app/modules/transactions/domain/models/transaction_confirm_command.dart';
import 'package:pi_mobile_app/modules/transactions/domain/models/transaction_liste.dart';
import 'package:pi_mobile_app/modules/transactions/domain/models/transaction_send_command.dart';
import 'package:pi_mobile_app/modules/transactions/domain/models/transaction_send_command_amount.dart';
import 'package:pi_mobile_app/modules/transactions/domain/models/transaction_send_command_motif.dart';
import 'package:pi_mobile_app/modules/transactions/domain/models/transaction_send_method.dart';
import 'package:pi_mobile_app/modules/transactions/domain/services/transaction_service.dart';

import '../infra/transaction_remote_port_mock.dart';

void main() {
  group('TransactionListe - cas succès', () {
    TransactionService service =
        TransactionService(MockTransactionOutputPort());
    test("TransactionListe - recents ", () async {
      await service
          .recents(limit: 2, compte: "CI32100008888")
          .then((value) => () {
                expect(value, {
                  "montant": 100.00,
                  "sens": "debit",
                  "motif": "Achat en ligne",
                  "clientNom": "Christian Pouye",
                  "clientPays": "SN",
                  "clientPhoto":
                      "https://sm.ign.com/ign_fr/cover/a/avatar-gen/avatar-generations_bssq.jpg",
                  "clientPSP": "PSP123",
                  "clientCompte": "Compte123",
                  "endToEndId": "E2E123",
                  "dateOperation": "2019-08-24T14:15:22.999Z"
                });
              });
    });

    test("TransactionListe - searchLocally ", () async {
      final transactionJson = {
        "data": [
          {
            "montant": 100.00,
            "sens": "debit",
            "motif": "Achat en ligne",
            "clientNom": "Christian Pouye",
            "clientPays": "SN",
            "clientPhoto":
                "https://sm.ign.com/ign_fr/cover/a/avatar-gen/avatar-generations_bssq.jpg",
            "clientPSP": "PSP123",
            "clientCompte": "Compte123",
            "endToEndId": "E2E123",
            "dateOperation": "2019-08-24T14:15:22.999Z"
          },
          {
            "montant": 55500.00,
            "sens": "credit",
            "clientNom": "Fougnigue Marc Arnauld Soro",
            "clientPays": "CI",
            "endToEndId": "ESNB00120230221153554KXvozkpNvhUk9e",
            "dateOperation": "2019-08-20T14:15:22.999Z"
          },
          {
            "montant": 100000.00,
            "sens": "debit",
            "clientNom": "Mariam Traore",
            "clientPays": "TG",
            "clientAlias": "e35bf776-a2d3-4693-9461-df5bfab95472",
            "endToEndId": "ESNB00120230219153554KXvozkpNvhUk7a",
            "dateOperation": "2019-08-18T14:15:22.999Z"
          },
          {
            "montant": 100.00,
            "sens": "debit",
            "motif": "Achat en ligne",
            "clientNom": "Mamadou Doucouré",
            "clientPays": "SN",
            "clientPSP": "PSP123",
            "clientCompte": "Compte123",
            "endToEndId": "E2E123",
            "dateOperation": "2019-08-24T14:15:22.999Z"
          },
          {
            "montant": 55500.00,
            "sens": "credit",
            "clientNom": "Drissa Sanou",
            "clientPays": "CI",
            "clientCompte": "e35bf776-a2d3-4693-9461-df5bfab95472",
            "endToEndId": "ESNB00120230221153554KXvozkpNvhUk9e",
            "dateOperation": "2019-08-20T14:15:22.999Z"
          },
          {
            "montant": 100000.00,
            "sens": "credit",
            "clientNom": "Khadidja Ndiaye",
            "clientPays": "TG",
            "clientCompte": "e35bf776-a2d3-4693-9461-df5bfab95472",
            "endToEndId": "ESNB00120230219153554KXvozkpNvhUk7a",
            "dateOperation": "2019-08-18T14:15:22.999Z"
          },
          {
            "montant": 100000.00,
            "sens": "credit",
            "clientNom": "Mboré Seye",
            "clientPays": "TG",
            "clientCompte": "e35bf776-a2d3-4693-9461-df5bfab95472",
            "endToEndId": "ESNB00120230219153554KXvozkpNvhUk7a",
            "dateOperation": "2019-08-18T14:15:22.999Z"
          },
          {
            "montant": 100.00,
            "sens": "debit",
            "motif": "Achat en ligne",
            "clientNom": "Amadou Ndiaye Dioum",
            "clientPays": "SN",
            "clientPSP": "PSP123",
            "clientCompte": "Compte123",
            "endToEndId": "E2E123",
            "dateOperation": "2019-08-24T14:15:22.999Z"
          }
        ],
        "meta": {"total": 10, "limit": 8}
      };
      await service.search(compte: "CI32100008888").then((value) => () {
            expect(value, TransactionListe.fromJson(transactionJson));
          });
    });

    test("TransactionListe - initier ", () async {
      final transactionJson = {
        "montant": 100.00,
        "sens": "debit",
        "motif": "Achat en ligne",
        "clientNom": "Amadou Ndiaye Dioum",
        "clientPays": "SN",
        "clientPSP": "PSP123",
        "clientCompte": "Compte123",
        "endToEndId": "E2E123",
        "dateOperation": "2019-08-24T14:15:22.999Z"
      };

      await service
          .initiate(TransactionSendCommand(
              compte: "CI32100008888",
              action: TransactionSendCommand.actionSendNow,
              method: TransactionSendMethod.alias))
          .then((value) => () {
                expect(value, Transaction.fromJson(transactionJson));
              });
    });
    test("TransactionListe - confirmer ", () async {
      final transactionJson = {
        "montant": 100.00,
        "sens": "debit",
        "motif": "Achat en ligne",
        "clientNom": "Amadou Ndiaye Dioum",
        "clientPays": "SN",
        "clientPSP": "PSP123",
        "clientCompte": "Compte123",
        "endToEndId": "E2E123",
        "dateOperation": "2019-08-24T14:15:22.999Z"
      };

      await service
          .confirm(TransactionConfirmCommand(
              confirmationDate: "2019-08-24T14:15:22.999Z",
              endToendId: "E2E123",
              confirmationMethode: "ok",
              motif: TransactionSendCommandMotif(value: "aide famille"),
              amount: TransactionSendCommandAmount(value: 3, solde: 2000)))
          .then((value) => () {
                expect(value, Transaction.fromJson(transactionJson));
              });
    });
  });
}
