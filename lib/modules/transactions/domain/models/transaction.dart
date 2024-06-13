enum TransactionSens { debit, credit }

enum TransactionStatut { irrevocable, rejete }

class Transaction {
  ///
  Transaction({
    required this.montant,
    required this.sens,
    this.motif,
    this.canal,
    required this.clientNom,
    required this.clientPays,
    this.clientPSP,
    this.clientPSPNom,
    this.clientPhoto,
    this.clientCompte,
    this.clientAlias,
    required this.endToEndId,
    this.dateOperation,
    this.statut,
  });

  //
  final double montant;
  final TransactionSens sens;
  final String? motif;
  final String? canal;
  // Si sens c'est débit , le client c'est le payeur
  // Si sens c'est crédit, le client c'est la payé
  final String clientNom;
  final String clientPays;
  final String? clientPSP; // PSP du client payé si iban ou other
  // Nom du PSP du client payé
  final String? clientPSPNom;
  // IBAN ou Other
  final String? clientCompte;
  // Alias du client
  final String? clientAlias;
  //
  final String endToEndId;
  // Aprés recherche d'alias on a l'info normalement si c'est défini
  final String? clientPhoto;

  // Date d'irrévocabilité
  DateTime? dateOperation;
  // Statut de la transaction
  TransactionStatut? statut;
  String? statutRaison;

  static Transaction fromJson(Map<dynamic, dynamic> json) {
    return Transaction(
      montant: double.parse(json['montant'].toString()),
      sens: json['sens'] == 'debit'
          ? TransactionSens.debit
          : TransactionSens.credit,
      motif: json['motif'] as String?,
      canal: json['canal'] as String?,
      clientNom: json['clientNom'] as String,
      clientPays: json['clientPays'] as String,
      clientPhoto: json['clientPhoto'] as String?,
      clientPSP: json['clientPSP'] as String?,
      clientCompte: json['clientCompte'] as String?,
      clientAlias: json['clientAlias'] as String?,
      endToEndId: json['endToEndId'] as String,
      dateOperation: json['dateOperation'] != null
          ? DateTime.parse(json['dateOperation'] as String)
          : null,
      statut: json['statut'] != null && json['statut'] == 'irrevocable'
          ? TransactionStatut.irrevocable
          : TransactionStatut.rejete,
    );
  }

  Map<dynamic, dynamic> toJson() {
    return {
      'montant': montant.toString(),
      'sens': sens == TransactionSens.debit ? 'debit' : 'credit',
      'motif': motif,
      'clientNom': clientNom,
      'clientPays': clientPays,
      'clientPSP': clientPSP,
      'clientPSPNom': clientPSPNom,
      'clientCompte': clientCompte,
      'clientAlias': clientAlias,
      'endToEndId': endToEndId,
      'canal': canal,
      'dateOperation':
          dateOperation != null ? dateOperation!.toIso8601String() : null,
      'statut': statut != null ? statut!.name : null
    };
  }
}
