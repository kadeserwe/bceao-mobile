import '../../../domain/models/transaction.dart';

class TransactionSearchEvent {
  String compte;
  List<Transaction> transactions;
  int? page;
  String? keyWord;
  String? categorie;
  String? sens;
  DateTime? dateDebut;
  DateTime? dateFin;
  TransactionSearchEvent({
    required this.compte, 
    required this.transactions,
    this.page,
    this.keyWord,
    this.categorie,
    this.sens,
    this.dateDebut,
    this.dateFin,
  });
}

class TransactionSearchListEvent extends TransactionSearchEvent {
  TransactionSearchListEvent({
    required super.compte, 
    required super.transactions, 
    super.page,
    super.keyWord,
    super.categorie,
    super.sens,
    super.dateDebut,
    super.dateFin,
  });
}