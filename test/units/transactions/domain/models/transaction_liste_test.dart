import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pi_mobile_app/modules/transactions/domain/models/transaction_liste.dart';
import 'package:pi_mobile_app/shared/models/liste_meta.dart';

void main() {
  group('Valid', () {
    test('Valid other', () async {
      // Arrange
      final json = {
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

      final transactionListe = TransactionListe.fromJson(json);
      // Accept
      expect(transactionListe, transactionListe);
    });
    test('isNotEmpty', () {
      // Arrange
      final json = {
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

      final transactionListe = TransactionListe.fromJson(json);

      // Accept
      expect(transactionListe.isNotEmpty, isTrue);
    });
  });
  group('Errors', () {
    test('Empty', () {
      // Arrange
      final transactionListe =
          TransactionListe(data: [], meta: ListeMeta(total: 0, limit: 0));

      // Accept
      expect(transactionListe.isEmpty, isTrue);
    });
  });
}

Future<dynamic> retrieveData(String resourcePath) async {
  final String data = await rootBundle.loadString("assets/json/$resourcePath");
  final map = jsonDecode(data);
  return map;
}
