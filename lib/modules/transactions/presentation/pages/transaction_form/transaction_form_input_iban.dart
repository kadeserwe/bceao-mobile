import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../core/assets.dart';
import '../../../../../shared/widgets/input_text.dart';
import '../../../domain/models/transaction_send_command.dart';
import '../../../domain/models/transaction_send_command_iban.dart';
import '../../bloc/transaction_send/transaction_send_bloc.dart';
import '../../bloc/transaction_send/transaction_send_event.dart';

class TransactionFormInputIban extends StatelessWidget {
  ///
  const TransactionFormInputIban({
    Key? key,
    required this.command,
    required this.traductions,
    this.transactionFormBloc,
    this.readOnly = false, // Add a default value for the readonly parameter
  }) : super(key: key);

  final TransactionSendCommand command;
  final TransactionSendBloc? transactionFormBloc;
  final AppLocalizations traductions;
  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    //
    final TextEditingController pasteCtrl = TextEditingController();
    if (command.iban != null && command.iban!.value != null) {
      pasteCtrl.text = command.iban!.value!;
      pasteCtrl.selection = TextSelection.fromPosition(TextPosition(
        offset: pasteCtrl.text.length,
      ));
    }
    //
    return CustomTextInput(
      labelText: traductions.transactionFormIbanLabel,
      // Forme du champ
      hintText: traductions.transactionFormIbanHint,
      controller: pasteCtrl,
      readOnly: readOnly,
      // Btn coller alias
      suffixIcon: IconButton(
        icon: ImageIcon(
          const AssetImage(Images.iconTransactionPasteAlias),
          color: Theme.of(context).colorScheme.onPrimary,
          size: 24,
        ),
        onPressed: () async {
          final clipboardData = await Clipboard.getData(Clipboard.kTextPlain);
          if (clipboardData != null && clipboardData.text != null) {
            String clipboardText = clipboardData.text!;
            command.iban = TransactionSendCommandIban(value: clipboardText);
            transactionFormBloc!.add(TransactionSendFormChangedEvent(command));
          }
        },
      ),
      // Message d'erreur à afficher
      messageError: command.iban != null && command.iban!.error != null
          ? getIbanErrorMessage(command.iban!.error!, traductions)
          : "",
      // Quand le texte change
      onChange: (value) {
        command.iban = TransactionSendCommandIban(value: value);
        transactionFormBloc!.add(TransactionSendFormChangedEvent(command));
      },
    );
  }

  /// Retourne le message d'erreur sur le champ nom d'utilisateur
  String getIbanErrorMessage(
    TransactionSendCommandIbanError error,
    AppLocalizations traductions,
  ) {
    // Empty iban
    if (error == TransactionSendCommandIbanError.empty) {
      return traductions.transactionFormIbanEmpty;
    }
    // Invalid iban format
    else if (error == TransactionSendCommandIbanError.invalid) {
      return traductions.transactionFormIbanInvalid;
    }
    // Not translated error
    else {
      return '';
    }
  }
}
