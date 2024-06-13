import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/router.dart';
import '../../../../core/theme.dart';
import '../../../../shared/widgets/notification_dialog.dart';
import '../../domain/models/alias_error.dart';
import '../bloc/alias_bloc.dart';
import '../bloc/alias_event.dart';

class AliasPageError extends StatelessWidget {
  //
  const AliasPageError({
    super.key,
    required this.error,
    required this.compte,
  });
  final AliasError error;
  final String compte;

  @override
  Widget build(BuildContext context) {
    AppLocalizations localisation = AppLocalizations.of(context)!;
    // Affiche l'erreur
    return NotificationDialog(
      height: _getHeight(),
      type: NotificationType.error,
      title: localisation.aliaErrorPageTitle,
      subtitle: _getSubtitle(localisation),
      description: _getDescription(localisation),
      btns: _getBtns(localisation, context),
    );
  }

  double _getHeight() {
    if (error == AliasError.aliasAlreadyExist) {
      return 500.0;
    } else {
      return 400.0;
    }
  }

  String? _getSubtitle(AppLocalizations localisation) {
    if (error == AliasError.aliasAlreadyExist) {
      return localisation.aliaErrorPageSubTitle;
    } else {
      return null;
    }
  }

  String? _getDescription(AppLocalizations localisation) {
    if (error == AliasError.aliasAlreadyExist) {
      return localisation.aliaErrorPageDescription;
    } else if (error == AliasError.connection) {
      return localisation.internetErrorSubtitle;
    } else if (error == AliasError.unknow) {
      return localisation.serverErrorSubtitle;
    } else {
      return null;
    }
  }

  List<NotificationBtn> _getBtns(
    AppLocalizations localisation,
    BuildContext context,
  ) {
    if (error == AliasError.aliasAlreadyExist) {
      return [
        NotificationBtn(
          btnText: localisation.aliaErrorPageReclamationBtnText,
          btnAction: () => AppRouter.go(context, AppRouter.aliasClaim),
        ),
        NotificationBtn(
          btnText: localisation.aliaErrorPageChoisisserBtnText,
          btnColor: Themer.primaryStroke,
          btnAction: () {
            context.read<AliasBloc>().add(CreateAliasSHIDEvent(compte));
          },
        ),
      ];
    } else {
      return [
        NotificationBtn(btnText: localisation.reessayer),
      ];
    }
  }
}
