import '../../../domain/models/transaction_liste.dart';

class TransactionRecentsEvent {
  final String compte;
  const TransactionRecentsEvent(this.compte);
}

class TransactionRecentsListEvent extends TransactionRecentsEvent {
  const TransactionRecentsListEvent(super.compte);
}

class TransactionRecentsRefreshEvent extends TransactionRecentsEvent {
  const TransactionRecentsRefreshEvent(super.compte, this.liste);

  final TransactionListe liste;
}
