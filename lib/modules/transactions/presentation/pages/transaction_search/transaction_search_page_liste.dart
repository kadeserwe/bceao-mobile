import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../../core/theme.dart';
import '../../../../../shared/widgets/amount_widget.dart';
import '../../../domain/models/transaction.dart';
import '../transaction_list_item_widget.dart';

class TransactionSearchPageListe extends StatelessWidget {
  final List<Transaction> transactions;
  final ScrollController? scrollController;

  ///
  const TransactionSearchPageListe({
    super.key,
    required this.transactions,
    this.scrollController,
  });

  @override
  Widget build(BuildContext context) {
    List<TransactionGroup> transactionsGroupList =
        groupTransactions(transactions);

    // Si la liste est vide, n'affiche rien
    if (transactionsGroupList.isEmpty) {
      return Expanded(
        child: Container(),
      );
    } else {
      return Expanded(
        child: ListView.builder(
          controller: scrollController,
          itemCount: transactionsGroupList.length,
          itemBuilder: (context, index) {
            final transactionsGroup = transactionsGroupList[index];
            return _buildTransactionSection(
              context,
              transactionsGroup,
            );
          },
        ),
      );
    }
  }

  // Regrouper les transactions par jour
  Widget _buildTransactionSection(
      BuildContext context, TransactionGroup transactionGroup) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Section header
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Jours
            Text(
              DateFormat('d MMMM')
                  .format(DateTime.parse(transactionGroup.jour)),
              style: Theme.of(context)
                  .textTheme
                  .displayLarge!
                  .copyWith(color: Themer.neural03Color),
            ),
            // Montant total
            AmountWidget(
              montant: transactionGroup.bilanOperation.toDouble(),
              showSymbol: false,
              style: Theme.of(context)
                  .textTheme
                  .displayLarge!
                  .copyWith(color: Themer.neural03Color),
            ),
          ],
        ),

        //
        const SizedBox(height: 8),

        // Liste de transaction par jour
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: transactionGroup.transactions.length,
          itemBuilder: (context, index) {
            final transaction = transactionGroup.transactions[index];
            return TransactionListItemWidget(
              transaction: transaction,
            );
          },
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}

// Ce model represente une sous groupe de transaction
class TransactionGroup {
  TransactionGroup(
      {
      // Jour
      required this.jour,
      // Bilan des opétations
      required this.bilanOperation,
      // Liste des transactions
      required this.transactions});

  final String jour;
  final int bilanOperation;
  final List<Transaction> transactions;
}

// Cette  fonction convertie une liste de transaction
// en liste en liste de sous groupe de transaction
// Les transactions sont donc regroupées  poar jour
// avec le bilan (somme de credits - somme des débits)
List<TransactionGroup> groupTransactions(List<Transaction> transactions) {
  Map<String, List<Transaction>> groupedTransactions = {};

  // Regrouper les transaction par jour
  for (var transaction in transactions) {
    String jour = transaction.dateOperation!.toIso8601String().split('T')[0];
    groupedTransactions[jour] = groupedTransactions[jour] ?? [];
    groupedTransactions[jour]!.add(transaction);
  }

  // Regrouper les transaction par jour avec le bilan des operation
  List<TransactionGroup> result = [];
  for (var entry in groupedTransactions.entries) {
    int bilanOperation = 0;
    for (var transaction in entry.value) {
      bilanOperation += transaction.montant.toInt();
    }
    result.add(TransactionGroup(
      jour: entry.key,
      bilanOperation: bilanOperation,
      transactions: entry.value,
    ));
  }
  return result;
}
