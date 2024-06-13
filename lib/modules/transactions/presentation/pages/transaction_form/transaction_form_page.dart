import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:pi_mobile_app/modules/transactions/presentation/bloc/transaction_send/transaction_send_event.dart';

import '../../../../../core/router.dart';
import '../../../../../shared/widgets/my_page_container.dart';
import '../../../../../shared/widgets/loading_page.dart';
import '../../../domain/models/transaction_send_command.dart';
import '../../../domain/models/transaction_send_method.dart';
import '../../bloc/transaction_send/transaction_send_bloc.dart';
import '../../bloc/transaction_send/transaction_send_state.dart';
import 'transaction_form_page_alias.dart';
import 'transaction_form_page_contact.dart';
import 'transaction_form_page_iban.dart';
import 'transaction_form_page_othr.dart';

class TransactionFormPage extends StatelessWidget {
  ///
  const TransactionFormPage({super.key});

  @override
  Widget build(BuildContext context) {
    AppLocalizations traductions = AppLocalizations.of(context)!;
    TransactionSendBloc transactionSendBloc =
        context.read<TransactionSendBloc>();

    return BlocConsumer<TransactionSendBloc, TransactionSendState>(
      listenWhen: (previous, current) =>
          current is TransactionSendFormVerificationAskingState ||
          current is TransactionSendFormVerificationLoadingState ||
          (previous is TransactionSendFormVerificationLoadingState &&
              current is TransactionSendFormInputState) ||
          current is TransactionSendInitialState,
      listener: (context, state) async {
        if (state is TransactionSendFormVerificationLoadingState) {
          CustomLoadingDialog.show(context);
        }
        if (state is TransactionSendFormInputState) {
          CustomLoadingDialog.hide(context);
        }
        // Show verification Page
        if (state is TransactionSendFormVerificationAskingState) {
          CustomLoadingDialog.hide(context);
          AppRouter.push(
            context,
            AppRouter.transactionFormVerification,
            params: transactionSendBloc,
          );
          //
        }
        // Annuler
        if (state is TransactionSendInitialState) {
          AppRouter.go(context, AppRouter.transactionSend);
        }
      },
      buildWhen: (previous, current) =>
          current is TransactionSendFormInputState,
      builder: (context, state) {
        if (state is TransactionSendFormInputState) {
          return Scaffold(
            // Pour avoir le bouton de retour
            appBar: AppBar(),
            // Contenu de la page
            body: MyPageContainer(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      child: _buildForm(state.command),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: ElevatedButton(
                      onPressed: state.command.isValid()
                          ? () {
                              // initiate
                              transactionSendBloc.add(
                                  TransactionSendInitiateEvent(state.command));
                            }
                          : null,
                      child: Text(traductions.transactionFormContinueBtn),
                    ),
                  ),
                ],
              ),
            ),
          );
        } else {
          return Container();
        }
      },
    );
  }

  /// Retourne les champs du formulaire en fonction du type de transaction
  /// et de la méthode de paiement demandée (alias, iban, othr)
  Widget _buildForm(
    TransactionSendCommand command,
  ) {
    TransactionSendMethod method = command.method;
    if (method == TransactionSendMethod.alias ||
        method == TransactionSendMethod.qrcode) {
      return TransactionFormPageAlias(formValues: command);
    } //
    else if (method == TransactionSendMethod.iban) {
      return TransactionFormPageIban(formValues: command);
    } //
    else if (method == TransactionSendMethod.contact) {
      return const TransactionFormPageContact();
    } //
    else {
      return const TransactionFormPageOthr();
    }
  }
}
