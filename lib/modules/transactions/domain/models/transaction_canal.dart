/// Canal de communication
/// Correspond au champ localInstrument des messages pacs.008 et pain.013
enum TransactionCanal {
  //
  /// Transfert par QR Code 731
  transfertParQrcode("731"),

  /// Transfert par Telephone 333
  transfertParTelephone("333"),

  /// Transfert par adresse de paiement 333
  transfertParSHID("333"),

  /// Transfert par compte 333
  transfertParCompte("333"),

  /// Transfert par request to pay 333
  transfertParRequestToPay("333"),

  /// Ordre de transfert bancaire 999
  ordreDeTransfertBancaire("999"),

  /// Paiement par QR Code Statique 000
  paiementParQrcodeStatique("000"),

  /// Paiement par QR Code Dynamique 400
  paiementParQrcodeDynamique("400"),

  /// Paiement par Request To Pay sur site 500
  paiementParRequestToPaySite("500"),

  /// Paiement par Request To Pay sur internet 521
  paiementParRequestToPayInternet("521"),

  /// Paiement par Request To Pay sur application mobile 621
  paiementParRequestToPayMobile("621"),

  /// Tout autre type de canal
  defaultCanal("333");

  // Codification du paramètre
  final String code;

  const TransactionCanal(this.code);
}
