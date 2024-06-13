import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../core/router.dart';
import '../../../domain/models/transaction_send_command.dart';
import '../../bloc/transaction_send/transaction_send_bloc.dart';
import '../../bloc/transaction_send/transaction_send_event.dart';
import '../../bloc/transaction_send/transaction_send_state.dart';
import 'transaction_form_input_contact.dart';
import 'transaction_form_input_othr.dart';

class TransactionFormPageContact extends StatelessWidget {
  ///
  const TransactionFormPageContact({super.key});

  @override
  Widget build(BuildContext context) {
    ///
    AppLocalizations traductions = AppLocalizations.of(context)!;

    // BLOC
    TransactionSendBloc transactionSendBloc =
        context.read<TransactionSendBloc>();
    //
    return BlocBuilder<TransactionSendBloc, TransactionSendState>(
      bloc: transactionSendBloc,
      buildWhen: (previous, current) =>
          current is TransactionSendFormInputState,
      builder: (context, state) {
        if (state is TransactionSendFormInputState) {
          //
          TransactionSendCommand formValues = state.command;
          //
          return Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // Titre de la page
              Text(
                traductions.transactionsSendFormContactTitle,
                style: Theme.of(context).textTheme.titleSmall,
              ),

              //
              const SizedBox(height: 5.0),

              // Sous titre de la page
              Text(
                traductions.transactionsSendFormContactSubtitle,
                style: Theme.of(context).textTheme.displaySmall,
              ),

              //
              const SizedBox(height: 32),

              // Champ Nom du contact
              TransactionFormInputContact(
                command: formValues,
                transactionFormBloc: transactionSendBloc,
                traductions: traductions,
              ),

              // Espacement de 16 pixels
              const SizedBox(height: 16),

              // Champ Alias
              TransactionFormInputOthr(
                command: formValues,
                transactionFormBloc: transactionSendBloc,
                traductions: traductions,
              ),

              // Bouton
              ElevatedButton(
                onPressed: formValues.isValid()
                    ? () {
                        transactionSendBloc
                            .add(TransactionSendInitiateEvent(formValues));
                        AppRouter.push(
                          context,
                          AppRouter.transactionFormVerification,
                          params: transactionSendBloc,
                        );
                      }
                    : null,
                child: Text(traductions.transactionFormSaveContactBtn),
              )
            ],
          );
        } //
        else {
          return Container();
        }
      },
    );
  }
}
