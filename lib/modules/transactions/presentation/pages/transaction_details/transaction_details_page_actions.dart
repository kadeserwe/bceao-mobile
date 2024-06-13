import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../core/assets.dart';
import '../../../../../shared/widgets/cta_widget.dart';
import '../../../domain/models/transaction.dart';

class TransactionDetailsPageActions extends StatelessWidget {
  ///
  const TransactionDetailsPageActions({
    super.key,
    required this.transaction,
  });

  final Transaction transaction;

  @override
  Widget build(BuildContext context) {
    AppLocalizations traductions = AppLocalizations.of(context)!;
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CtaWidget(
              image: Images.arrowUp,
              label: transaction.sens.name == TransactionSens.debit.name
                  ? traductions.homeActionSend
                  : traductions.transactionDetailsRetourner,
              action: () => {debugPrint("Envoyer")},
            ),
            CtaWidget(
              image: Images.arrowDown,
              label: traductions.transactionDetailsRecevoir,
              action: () => {debugPrint("Recevoir")},
            ),
            CtaWidget(
              image: Images.transactionPartager,
              label: traductions.transactionDetailsPartager,
              action: () => {debugPrint("Partager")},
            ),
            CtaWidget(
              image: Images.transactionPlanifier,
              label: traductions.transactionDetailsPlanifier,
              action: () => {debugPrint("Planifier")},
            ),
          ],
        ),
      ),
    );
  }
}
