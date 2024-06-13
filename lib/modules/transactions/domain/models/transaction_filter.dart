class TransactionFilter {

  TransactionFilter({
    this.dateDebut,
    this.dateFin,
    this.categorie,
    this.sens
  });
  DateTime? dateDebut;
  DateTime? dateFin;
  String? categorie;
  String? sens;

  TransactionFilter.fromJson(Map<String, dynamic> json){
    dateDebut = json['dateDebut'] as DateTime ?;
    dateFin = json['dateFin'] as DateTime ?;
    sens = json['sens'] as String ?;
    categorie = json['categorie'] as String ?;
  }

  Map<String, dynamic> toJson() {
    final data = <String, dynamic>{};
    data['dateDebut'] = dateDebut;
    data['dateFin'] = dateFin;
    data['categorie'] = categorie;
    data['sens'] = sens;
    return data;
  }
}