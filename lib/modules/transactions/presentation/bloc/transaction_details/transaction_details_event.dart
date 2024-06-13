abstract class TransactionDetailsEvent {
  const TransactionDetailsEvent();
}

class TransactionDetailsInitial extends TransactionDetailsEvent {}

class RecuperationTransactionDetailsEvent extends TransactionDetailsEvent {
  final String transactionId;
  RecuperationTransactionDetailsEvent(this.transactionId);
}

class ChargerTicketDeCaisseEvent extends TransactionDetailsEvent {
  final String transactionId;
  final String filePath;
  ChargerTicketDeCaisseEvent(this.transactionId, this.filePath);
}

class ChangerCategorieEvent extends TransactionDetailsEvent {
  final String transactionId;
  final String categorie;
  ChangerCategorieEvent(this.transactionId, this.categorie);
}

class SupprimerTicketDeCaisseEvent extends TransactionDetailsEvent {
  final String transactionId;
  final String filePath;
  SupprimerTicketDeCaisseEvent(this.transactionId, this.filePath);
}
