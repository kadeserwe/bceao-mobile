import 'transaction_send_command_amount.dart';
import 'transaction_send_command_motif.dart';

/// Modele de demande d'envoie d'un transfert
class TransactionConfirmCommand {
  //
  TransactionConfirmCommand({
    required this.endToendId,
    required this.confirmationDate,
    required this.confirmationMethode,
    this.motif,
    this.amount,
  });

  // Transfert
  String endToendId;
  TransactionSendCommandAmount? amount;
  TransactionSendCommandMotif? motif;
  // Confirmation
  String confirmationDate;
  String confirmationMethode;

  // Type d'operations transactionnelles possibles
  static const String actionSendNow = "send_now"; // paiement immediat
  static const String actionSendSchedule =
      "send_schedule"; // paiement programmé
  static const String actionReceiveNow = "receive_now"; // demande de paiement

  bool isValid() {
    if (amount != null) amount!.isValid();
    if (motif != null) motif!.isValid();
    return (amount != null && amount!.isValid()) &&
        (motif == null || (motif != null && motif!.isValid()));
  }

  /// Convertit un objet TransactionSendCommand en JSON
  Map<String, dynamic> toJson() {
    Map<String, dynamic> json = {
      'montant': amount?.value,
      'confirmationDate': confirmationDate,
      'confirmationMethode': confirmationMethode,
    };
    if (motif != null) {
      json['motif'] = motif?.value;
    }

    return json;
  }
}
