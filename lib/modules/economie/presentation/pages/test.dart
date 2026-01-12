import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../core/di.dart';
import '../../../../../core/router.dart';
import '../../../../../core/theme.dart';
import '../../../../../shared/widgets/my_page_container.dart';
import '../../../alias/domain/models/alias.dart';
import '../../../alias/presentation/bloc/alias_bloc.dart';
import '../../../alias/presentation/bloc/alias_state.dart';
import '../../../transactions/domain/models/transaction_send_command.dart';
import '../../../transactions/presentation/bloc/transaction_send/transaction_send_bloc.dart';
import '../../../transactions/presentation/bloc/transaction_send/transaction_send_event.dart';
import '../../../transactions/presentation/bloc/transaction_send/transaction_send_state.dart';
import '../../../transactions/presentation/pages/transaction_send/transaction_send_page_contacts.dart';
import '../../../transactions/presentation/pages/transaction_send/transaction_send_page_input.dart';
import '../../../transactions/presentation/pages/transaction_send/transaction_send_page_options.dart';
import '../../../transactions/presentation/pages/transaction_send/transaction_send_page_recents.dart';

class Test extends StatelessWidget {
  ///
  const Test({super.key, required this.action, this.canal});

// send_now, receive_now, send_schedule
  final String ? action;

// Canal de communication
  final String? canal;

  @override
  Widget build(BuildContext context) {
//
    AppLocalizations traductions = AppLocalizations.of(context)!;
// Compte numéro
    Alias alias = (context.read<AliasBloc>().state as AliasExistState).alias;
// Bloc send transaction
    TransactionSendBloc transactionSendBloc = TransactionSendBloc(
      Di.getTransactionInputPort(),
      Di.getCompteInputPort(),
      Di.getParticipantInputPort(),
      Di.getPermissionInputPort(),
    )..add(TransactionSendListRecentsEvent(alias.compte));


          return MyPageContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    BackButton(
                      onPressed: () {
                        AppRouter.pop(context);
                      },
                    ),
                  ],
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: ListView(
                      children: [
// Input de recherche d'un contact et btn qrcode
                        const TransactionSendPageInput(),
                        const SizedBox(height: 54),
// Boutons d'actions pour faire la transaction
                     //   Text("frfrf"
                      Text(
                          action != TransactionSendCommand.actionReceiveNow
                              ? traductions.transactionsSendTitleTransfert
                              : traductions.transactionsSendTitleRequest2Pay,
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall! //
                              .copyWith(color: Themer.neural05Color),
                        ),
                        const SizedBox(height: 17),
                        TransactionSendPageOptions(action: 'action'),
// Transferts recents
                        const SizedBox(height: 32),
                        TransactionSendPageRecents(
                          //transactions: state.transactions,
                        ),
// Contacts
                        const SizedBox(height: 32),
                       // const TransactionSendPageContacts(),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );

  }
}


