import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../core/router.dart';
import '../../../../security/presentation/bloc/identification/identification_bloc.dart';
import '../../../../security/presentation/bloc/identification/identification_event.dart';
import '../../../../security/presentation/bloc/identification/identification_state.dart';
import '../../../domain/models/transaction_send_command.dart';
import '../../bloc/transaction_send/transaction_send_bloc.dart';
import '../../bloc/transaction_send/transaction_send_event.dart';

class TransactionFormBtnConfirm extends StatelessWidget {
  ///
  const TransactionFormBtnConfirm({
    super.key,
    required this.command,
    required this.transactionSendBloc,
    required this.traductions,
  });

  final TransactionSendCommand command;
  final TransactionSendBloc transactionSendBloc;
  final AppLocalizations traductions;

  @override
  Widget build(BuildContext context) {
    return BlocListener<IdentificationBloc, IdentificationState>(
      listener: (context, state) async {
        // Pour afficher page code pin form
        if (state is IdentificationRequiredState) {
          AppRouter.push(context, AppRouter.identificationCheck);
        }
        // Pour envoyer la transaction après confirmation
        if (state is IdentificationSuccessState) {
          transactionSendBloc.add(TransactionSendConfirmEvent(command));
        }
      },
      listenWhen: (previous, current) =>
          previous is IdentificationSuccessState ||
          current is IdentificationSuccessState,
      child: SizedBox(
        height: 56,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // schedule
            FloatingActionButton(
              onPressed: () {
                transactionSendBloc.add(TransactionSendScheduleEvent(command));
              },
              elevation: 0,
              heroTag: "schedule",
              child: const Icon(Icons.calendar_month_outlined, size: 24),
            ),
            // Refuse
            // Séparateur
            const SizedBox(width: 16),
            Expanded(
              child: FilledButton.tonal(
                onPressed: () {
                  // reject
                  transactionSendBloc.add(TransactionSendRejectEvent(command));
                },
                child: Text(traductions.transactionFormVerificationBtnReject),
              ),
            ),
            // Séparateur
            const SizedBox(width: 16),
            // Confirm
            Expanded(
              child: ElevatedButton(
                onPressed: () async {
                  // Authorize
                  context
                      .read<IdentificationBloc>() //
                      .add(const AskIdentificationBeforeActionEvent());
                },
                child: Text(traductions.transactionFormVerificationBtnConfirm),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
