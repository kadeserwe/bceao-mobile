import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../shared/widgets/input_amount.dart';
import '../../../domain/models/transaction_send_command.dart';
import '../../../domain/models/transaction_send_command_amount.dart';
import '../../bloc/transaction_send/transaction_send_bloc.dart';
import '../../bloc/transaction_send/transaction_send_event.dart';

class TransactionFormInputAmount extends StatelessWidget {
  ///
  const TransactionFormInputAmount({
    Key? key,
    required this.command,
    required this.traductions,
    this.controller,
    this.transactionFormBloc,
    this.readOnly = false, // Add a default value for the readonly parameter
  }) : super(key: key);

  final TransactionSendCommand command;
  final TransactionSendBloc? transactionFormBloc;
  final TextEditingController? controller;
  final AppLocalizations traductions;
  final bool readOnly;

  @override
  Widget build(BuildContext context) {
    //
    return InputAmount(
      //
      solde: command.solde ?? 0,
      hintText: traductions.transactionFormAmountHint,
      // Message d'erreur à afficher
      messageError: command.amount != null && command.amount!.error != null
          ? getAmountErrorMessage(command.amount!.error!, traductions)
          : "",
      // Quand le texte change
      onChange: (value) {
        command.amount = TransactionSendCommandAmount(
          value: value.isNotEmpty ? double.parse(value) : 0.0,
          solde: command.solde,
        );
        transactionFormBloc!.add(TransactionSendFormChangedEvent(command));
      },
      controller: controller,
      readOnly: readOnly,
    );
  }

  /// Retourne le message d'erreur sur le champ nom d'utilisateur
  String getAmountErrorMessage(
    TransactionSendCommandAmountError error,
    AppLocalizations traductions,
  ) {
    // Empty amount
    if (error == TransactionSendCommandAmountError.empty) {
      return traductions.transactionFormAmountEmpty;
    }
    // Invalid amount (insufficient balance)
    else if (error == TransactionSendCommandAmountError.invalid) {
      return traductions.transactionFormAmountInvalid;
    }
    // Invalid amount (too low)
    else if (error == TransactionSendCommandAmountError.low) {
      return traductions.transactionFormAmountLow;
    }
    // Not translated error
    else {
      return '';
    }
  }
}
