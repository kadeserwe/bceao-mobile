import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:intl/intl.dart';
import 'package:logger/logger.dart';

import '../../../../../core/assets.dart';
import '../../../../../core/theme.dart';
import '../../../../../shared/widgets/amount_widget.dart';
import '../../../domain/models/transaction.dart';
import '../../../domain/models/transaction_liste.dart';
import '../transaction_list_loading_widget.dart';

class TransactionSendPageRecents extends StatelessWidget {
  //
  const TransactionSendPageRecents({super.key, this.transactions});

  /// input liste des transactions
  final TransactionListe? transactions;

  @override
  Widget build(BuildContext context) {
    //
    AppLocalizations traductions = AppLocalizations.of(context)!;
    if (transactions != null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (transactions != null && transactions!.isNotEmpty) ...[
            Text(
              traductions.transactionsSendTitleRecents,
              style: Theme.of(context)
                  .textTheme
                  .headlineSmall! //
                  .copyWith(color: Themer.neural05Color),
            ),
            const SizedBox(height: 17),
          ],
          Card(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: ListView.builder(
                padding: const EdgeInsets.all(0),
                itemCount: transactions!.data.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, index) => TransactionSendPageRecentsItem(
                  transaction: transactions!.data[index],
                ),
              ),
            ),
          )
        ],
      );
    } else {
      return const TransactionListLoadingWidget();
    }
  }
}

class TransactionSendPageRecentsItem extends StatelessWidget {
  ///
  const TransactionSendPageRecentsItem({super.key, required this.transaction});

  /// Pour écrire des logs
  static final logger = Logger();

  /// Liste des transactions à afficher
  final Transaction transaction;

  @override
  Widget build(BuildContext context) {
    //
    AppLocalizations traductions = AppLocalizations.of(context)!;

    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Stack(
        children: [
          const CircleAvatar(
            backgroundImage: AssetImage(Images.transactionAvatar),
          ),
          Positioned(
            right: -2,
            bottom: -2,
            child: Container(
              width: 20,
              height: 20,
              decoration: ShapeDecoration(
                color: _getSensColor(context, transaction),
                shape: const CircleBorder(
                    side: BorderSide(
                  width: 2,
                  color: Colors.white,
                )),
              ),
              child: Center(child: _getSensIcon(context, transaction)),
            ),
          ),
        ],
      ),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Nom et prenoms du client
          Expanded(
            child: Text(
              transaction.clientNom,
              style: Theme.of(context).textTheme.headlineSmall,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          // Montant
          Padding(
            padding: const EdgeInsets.only(left: 8),
            child: Text(
              DateFormat('d MMM').format(transaction.dateOperation!),
              style: Theme.of(context)
                  .textTheme
                  .displaySmall!
                  . //
                  copyWith(color: Themer.neural04Color),
            ),
          ),
        ],
      ),
      // Montant envoyé ou reçu
      subtitle: AmountWidget(
        montant: transaction.montant,
        showSymbol: false,
        prefixText: transaction.sens.name == TransactionSens.debit.name
            ? traductions.transactionsSendRecentItemYouSend
            : traductions.transactionsSendRecentItemYouReceive,
        // surfixText: 'francs CFA',
        style: Theme.of(context).textTheme.displaySmall,
      ),
      onTap: () {
        // envoie à un client à qui tu as dejà payé ou qui t'a payé
        logger.i('send money to ${transaction.clientCompte} '
            '${transaction.clientNom} ${transaction.clientPays}');
      },
    );
  }

  Color _getSensColor(BuildContext context, Transaction transaction) {
    if (transaction.sens == TransactionSens.debit) {
      return Theme.of(context).colorScheme.error;
    } else if (transaction.sens == TransactionSens.credit) {
      return Themer.successColor;
    } else {
      return Themer.neural01Color;
    }
  }

  Icon? _getSensIcon(BuildContext context, Transaction transaction) {
    if (transaction.sens == TransactionSens.debit) {
      return const Icon(Icons.arrow_back, size: 14, color: Colors.white);
    } else if (transaction.sens == TransactionSens.credit) {
      return const Icon(Icons.arrow_forward, size: 14, color: Colors.white);
    } else {
      return null;
    }
  }
}
