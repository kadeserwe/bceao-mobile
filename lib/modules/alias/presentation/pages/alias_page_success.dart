import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../shared/widgets/notification_dialog.dart';

class AliasPageSuccess extends StatelessWidget {
  //
  const AliasPageSuccess({super.key});

  @override
  Widget build(BuildContext context) {
    AppLocalizations localisation = AppLocalizations.of(context)!;
    return NotificationDialog(
      height: 500,
      type: NotificationType.success,
      title: localisation.aliaSuccessPageTitle,
      subtitle: localisation.aliaSuccessPageSubTitle,
      description: localisation.aliaSuccessPageDescription,
      btnText: localisation.aliaSuccessPageBtnText,
    );
  }
}
