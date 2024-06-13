import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../shared/widgets/input_text.dart';
import '../../../domain/models/transaction_send_command.dart';
import '../../../domain/models/transaction_send_command_contact.dart';
import '../../bloc/transaction_send/transaction_send_bloc.dart';
import '../../bloc/transaction_send/transaction_send_event.dart';

class TransactionFormInputContact extends StatelessWidget {
  ///
  const TransactionFormInputContact({
    Key? key,
    required this.command,
    required this.traductions,
    this.transactionFormBloc,
    this.readonly = false,
  }) : super(key: key);

  final TransactionSendCommand command;
  final TransactionSendBloc? transactionFormBloc;
  final AppLocalizations traductions;
  final bool readonly;

  @override
  Widget build(BuildContext context) {
    //
    return CustomTextInput(
      labelText: traductions.transactionFormContactLabel,
      // Message d'erreur à afficher
      messageError: command.contact != null && command.contact!.error != null
          ? getContactErrorMessage(command.contact!.error!, traductions)
          : "",
      // Quand le texte change
      onChange: (value) {
        command.contact = TransactionSendCommandContact(value: value);
        transactionFormBloc!.add(TransactionSendFormChangedEvent(command));
      },
    );
  }

  /// Retourne le message d'erreur sur le champ nom d'utilisateur
  String getContactErrorMessage(
    TransactionSendCommandContactError error,
    AppLocalizations traductions,
  ) {
    // Empty name
    if (error == TransactionSendCommandContactError.empty) {
      return traductions.transactionFormContactEmpty;
    }
    // Not translated error
    else {
      return '';
    }
  }
}
