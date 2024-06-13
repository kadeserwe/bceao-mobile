import '../../../domain/models/transaction_liste.dart';

class TransactionSearchState {
  //
  TransactionListe transactions;
  String? keyWord;
  String? categorie;
  String? sens;
  DateTime? dateDebut;
  DateTime? dateFin;
  TransactionSearchState({
    required this.transactions,
    this.keyWord,
    this.categorie,
    this.sens,
    this.dateDebut,
    this.dateFin,
  });
}

final class TransactionSearchInitialState extends TransactionSearchState {
  TransactionSearchInitialState({
    required super.transactions, 
    super.keyWord,
    super.categorie,
    super.sens,
    super.dateDebut,
    super.dateFin,
  });
}

final class TransactionSearchLoadingState extends TransactionSearchState {
  TransactionSearchLoadingState({
    required super.transactions, 
    super.keyWord,
    super.categorie,
    super.sens,
    super.dateDebut,
    super.dateFin,
  });
}

final class TransactionSearchListState extends TransactionSearchState {
  TransactionSearchListState({
    required super.transactions, 
    super.keyWord,
    super.categorie,
    super.sens,
    super.dateDebut,
    super.dateFin,
  });
}
