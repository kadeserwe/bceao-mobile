import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../core/router.dart';
import '../../../../../core/theme.dart';
import '../../../../../shared/widgets/notification_dialog.dart';
import '../../../domain/models/transaction.dart';

class TransactionSendPageSuccess extends StatelessWidget {
  ///
  const TransactionSendPageSuccess({
    super.key,
    required this.transaction,
  });

  final Transaction transaction;

  @override
  Widget build(BuildContext context) {
    //
    AppLocalizations localisation = AppLocalizations.of(context)!;
    //
    return NotificationDialog(
      height: 350,
      type: NotificationType.success,
      message: localisation.transactionsSendSuccessBtnTitle(
        transaction.clientNom,
      ),
      btnText: localisation.transactionsSendSuccessBtnVoir,
      btnAction: () => {
        AppRouter.pushReplacement(
          context,
          AppRouter.transactionSendDetails,
          params: transaction,
        )
      },
      btnColor: Themer.primaryStroke,
    );
  }
}
