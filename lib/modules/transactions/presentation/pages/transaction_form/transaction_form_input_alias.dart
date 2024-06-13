import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../core/assets.dart';
import '../../../../../shared/widgets/input_text.dart';
import '../../../domain/models/transaction_send_command.dart';
import '../../../domain/models/transaction_send_command_alias.dart';
import '../../bloc/transaction_send/transaction_send_bloc.dart';
import '../../bloc/transaction_send/transaction_send_event.dart';

class TransactionFormInputAlias extends StatelessWidget {
  ///
  const TransactionFormInputAlias({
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
    TextEditingController? pasteCtrl = TextEditingController();
    if (command.alias != null && command.alias!.value != null) {
      pasteCtrl.text = command.alias!.value!;
      pasteCtrl.selection = TextSelection.fromPosition(TextPosition(
        offset: pasteCtrl.text.length,
      ));
    }
    //
    return CustomTextInput(
      labelText: traductions.transactionFormAliasLabel,
      // Forme du champ
      hintText: traductions.transactionFormAliasHint,
      controller: pasteCtrl,
      readOnly: readOnly,
      // Btn coller alias
      suffixIcon: readOnly
          ? null
          : IconButton(
              icon: ImageIcon(
                const AssetImage(Images.iconTransactionPasteAlias),
                color: Theme.of(context).colorScheme.onPrimary,
                size: 24,
              ),
              onPressed: readOnly
                  ? null
                  : () async {
                      final clipboardData =
                          await Clipboard.getData(Clipboard.kTextPlain);
                      if (clipboardData != null && clipboardData.text != null) {
                        String clipboardText = clipboardData.text!;
                        command.alias =
                            TransactionSendCommandAlias(value: clipboardText);
                        transactionFormBloc!
                            .add(TransactionSendFormChangedEvent(command));
                      }
                    },
            ),
      // Message d'erreur à afficher
      messageError: command.alias != null && command.alias!.error != null
          ? getAliasErrorMessage(command.alias!.error!)
          : "",
      // Quand le texte change
      onChange: (value) {
        command.alias = TransactionSendCommandAlias(value: value);
        transactionFormBloc!.add(TransactionSendFormChangedEvent(command));
      },
    );
  }

  /// Retourne le message d'erreur sur le champ nom d'utilisateur
  String getAliasErrorMessage(TransactionSendCommandAliasError error) {
    // Empty alias
    if (error == TransactionSendCommandAliasError.empty) {
      return traductions.transactionFormAliasEmpty;
    }
    // Invalid alias
    else if (error == TransactionSendCommandAliasError.invalid) {
      return traductions.transactionFormAliasInvalid;
    }
    // Not translated error
    else {
      return '';
    }
  }
}
