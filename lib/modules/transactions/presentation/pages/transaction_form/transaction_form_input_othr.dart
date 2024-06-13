import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../shared/widgets/input_text.dart';
import '../../../domain/models/transaction_send_command.dart';
import '../../../domain/models/transaction_send_command_othr.dart';
import '../../bloc/transaction_send/transaction_send_bloc.dart';
import '../../bloc/transaction_send/transaction_send_event.dart';

class TransactionFormInputOthr extends StatelessWidget {
  ///
  const TransactionFormInputOthr({
    Key? key,
    required this.command,
    required this.traductions,
    this.transactionFormBloc,
    this.readonly = false, // Add a default value for the readonly parameter
  }) : super(key: key);

  final TransactionSendCommand command;
  final TransactionSendBloc? transactionFormBloc;
  final AppLocalizations traductions;
  final bool readonly;

  @override
  Widget build(BuildContext context) {
    //
    return CustomTextInput(
      labelText: traductions.transactionFormOthrLabel,
      // Forme du champ
      hintText: traductions.transactionFormOthrHint,
      // Message d'erreur à afficher
      messageError: command.othr != null && command.othr!.error != null
          ? getOthrErrorMessage(command.othr!.error!, traductions)
          : "",
      // Quand le texte change
      onChange: (value) {
        command.othr = TransactionSendCommandOthr(value: value);
        transactionFormBloc!.add(TransactionSendFormChangedEvent(command));
      },
    );
  }

  /// Retourne le message d'erreur sur le champ nom d'utilisateur
  String getOthrErrorMessage(
    TransactionSendCommandOthrError error,
    AppLocalizations traductions,
  ) {
    // Empty account number
    if (error == TransactionSendCommandOthrError.empty) {
      return traductions.transactionFormOthrEmpty;
    }
    // Not translated error
    else {
      return '';
    }
  }
}
