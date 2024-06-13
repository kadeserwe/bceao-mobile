enum TransactionSens { debit, credit }

class TransactionSendResponse {
  ///
  TransactionSendResponse({
    required this.endToEndId,
    required this.dateIrrevocabilite,
    required this.statut,
    this.codeRejet,
  });

  final String endToEndId;
  final DateTime? dateIrrevocabilite; // Date d'irrévocabilité
  final String? codeRejet;
  final String statut;

  factory TransactionSendResponse.fromJson(Map<dynamic, dynamic> json) {
    return TransactionSendResponse(
      statut: json['statut'] as String,
      codeRejet: json['codeRejet'] as String?,
      endToEndId: json['endToEndId'] as String,
      dateIrrevocabilite: json['dateIrrevocabilite'] != null
          ? DateTime.parse(json['dateIrrevocabilite'] as String)
          : null,
    );
  }
}
