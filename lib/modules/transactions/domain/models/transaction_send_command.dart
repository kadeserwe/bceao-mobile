import 'transaction_send_command_alias.dart';
import 'transaction_send_command_amount.dart';
import 'transaction_send_command_contact.dart';
import 'transaction_send_command_iban.dart';
import 'transaction_send_command_motif.dart';
import 'transaction_send_command_othr.dart';
import 'transaction_send_method.dart';

/// Modele de demande d'envoie d'un transfert
class TransactionSendCommand {
  //
  TransactionSendCommand({
    required this.compte,
    required this.action,
    required this.method,
    this.canal,
    this.txId,
    this.solde,
    this.alias,
    this.iban,
    this.othr,
    this.contact,
    this.amount,
    this.motif,
  });

  // Envoie, Demande
  String action;
  // Methode d'envoie
  TransactionSendMethod method;
  // Solde du client
  double? solde;
  // Canal de communication
  String? canal;

  // TxId
  String? txId;

  TransactionSendCommandAlias? alias;
  TransactionSendCommandIban? iban;
  TransactionSendCommandOthr? othr;
  TransactionSendCommandContact? contact;
  TransactionSendCommandAmount? amount;
  TransactionSendCommandMotif? motif;

  // Participant payé Code
  String? pspCode;
  // Participant payé Pays
  String? pspPays;
  // Participant payé Nom
  String? pspNom;

  // Position
  double? latitude;
  double? longitude;

  // Compte payeur
  String compte;

  // Type d'operations transactionnelles possibles
  static const String actionSendNow = "send_now"; // paiement immediat
  static const String actionSendSchedule =
      "send_schedule"; // paiement programmé
  static const String actionReceiveNow = "receive_now"; // demande de paiement

  bool isValid() {
    if (alias != null) alias!.isValid();
    if (amount != null) amount!.isValid();
    if (motif != null) motif!.isValid();
    if (iban != null) iban!.isValid();
    if (othr != null) othr!.isValid();
    return ((alias != null && alias!.isValid()) ||
            (iban != null && iban!.isValid()) ||
            (othr != null && othr!.isValid())) &&
        (amount != null && amount!.isValid()) &&
        (motif == null || (motif != null && motif!.isValid()));
  }

  /// Convertit un objet TransactionSendCommand en JSON
  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {
      'compte': compte,
      'canal': canal,
      'montant': amount?.value,
      'payePSP': pspCode,
      'latitude': latitude,
      'longitude': longitude,
    };
    if (txId != null) {
      json['txId'] = txId;
    }
    if (motif != null) {
      json['motif'] = motif?.value;
    }
    // Add properties based on the selected method
    switch (method) {
      case TransactionSendMethod.alias:
        json['alias'] = alias?.value;
        break;
      case TransactionSendMethod.qrcode:
        json['alias'] = alias?.value;
        break;
      case TransactionSendMethod.iban:
        json['iban'] = iban?.value;
        json['payePSP'] = pspCode;
        break;
      case TransactionSendMethod.othr:
        json['othr'] = othr?.value;
        json['payePSP'] = pspCode;
        break;
      case TransactionSendMethod.contact:
        json['alias'] = alias?.value;
        break;
      default:
        break;
    }
    return json;
  }
}
