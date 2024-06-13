import 'package:flutter_test/flutter_test.dart';
import 'package:pi_mobile_app/modules/transactions/domain/models/transaction.dart';

void main() {
  group('Valid', () {
    test('Valid other', () {
      // Arrange
      final transaction = Transaction(
          montant: 100.00,
          sens: TransactionSens.debit,
          motif: "Achat en ligne",
          clientNom: "Amadou Ndiaye Dioum",
          clientPSPNom: "SBANK",
          clientCompte: "FMASORO123",
          clientPays: "SN",
          clientPSP: "PSP123",
          clientAlias: "539335b7-ed13-408a-995e-83cb0f3ce0a5",
          endToEndId: "E2E123",
          dateOperation: DateTime(2023, 12, 4, 14, 30));

      // Accept
      final json = {
        'montant': '100.0',
        'sens': 'debit',
        'motif': 'Achat en ligne',
        'clientNom': 'Amadou Ndiaye Dioum',
        'clientPays': 'SN',
        'clientPSP': 'PSP123',
        'clientPSPNom': 'SBANK',
        'clientCompte': 'FMASORO123',
        'clientAlias': '539335b7-ed13-408a-995e-83cb0f3ce0a5',
        'endToEndId': 'E2E123',
        'canal': null,
        'dateOperation': '2023-12-04T14:30:00.000',
        'statut': null
      };
      expect(transaction.toJson(), json);
    });
  });
}
