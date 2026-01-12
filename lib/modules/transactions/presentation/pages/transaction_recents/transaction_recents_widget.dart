import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../core/di.dart';
import '../../../../../core/router.dart';
import '../../../../../core/theme.dart';
import '../../../../alias/domain/models/alias.dart';
import '../../../../alias/presentation/bloc/alias_bloc.dart';
import '../../../../alias/presentation/bloc/alias_state.dart';
import '../../../../config/adapters/ui/bloc/config_bloc.dart';
import '../../../domain/models/transaction.dart';
import '../../bloc/transaction_recents/transaction_recents_bloc.dart';
import '../../bloc/transaction_recents/transaction_recents_event.dart';
import '../../bloc/transaction_recents/transaction_recents_state.dart';
import '../transaction_list_item_widget.dart';
import '../transaction_list_loading_widget.dart';

class TransactionRecentsWidget extends StatelessWidget {
  ///
  const TransactionRecentsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    //
    AppLocalizations traductions = AppLocalizations.of(context)!;
    // Config BLOC
    final configBloc = context.read<ConfigBloc>();

    // Compte numéro
    Alias alias = (context.read<AliasBloc>().state as AliasExistState).alias;

    // Recents transactions bloc
    TransactionRecentsBloc transactionsBloc = TransactionRecentsBloc(
      configBloc,
      Di.getTransactionInputPort(),
    )..add(TransactionRecentsListEvent(alias.compte));

    return BlocProvider<TransactionRecentsBloc>(
      create: (_) => transactionsBloc,
      child: BlocBuilder<TransactionRecentsBloc, TransactionRecentsState>(
        bloc: transactionsBloc,
        builder: (context, state) {
          // Liste des transactions récupérée
          if (state is TransactionRecentsListState ||
              state is TransactionRecentsLoadingState) {
            List<Transaction> transactions = state.transactions.data;
            print("--------state.transactions.data+++++++++++++++");
          //  print(state.transactions.data);
            print("+++++++++++state.transactions.data+++++++++++++++");
            state.transactions.data.forEach((element) {
      print("--------forEach+++++++++++++++");
      print(element.clientNom);
      print(transactions.isEmpty);
      print(transactions.isNotEmpty);
      print("+++++++++++forEach.data+++++++++++++++");
                  });


            // Si la liste est vide, n'affiche rien
            if (transactions.isEmpty) {
              return Container();
            } else {
              return Column(
                children: [
                  // Entete : titre et icon button
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Titre
                      Text(
                        traductions.homeTransactions,
                        style: Theme.of(context)
                            .textTheme
                            .displayLarge!
                            .copyWith(color: Themer.neural04Color),
                      ),
                      IconButton(
                        padding: EdgeInsets.zero,
                        onPressed: () {},
                        icon: const Icon(Icons.more_horiz),
                      ),
                    ],
                  ),
                  // Liste
                  ListView.builder(
                    padding: const EdgeInsets.all(0),
                    itemCount: transactions.length,
                    shrinkWrap: true,
                    itemBuilder: (context, index) => TransactionListItemWidget(
                      transaction: transactions[index],

                    ),
                  ),

                  // Tout afficher Btn s'il reste d'autres éléments à afficher
                  if (state.transactions.meta.total > transactions.length) ...[

                    const SizedBox(height: 12),
                    TextButton(
                      onPressed: () {
                        AppRouter.push(context, AppRouter.transactionSearch);
                        print("*********************state.transactions.data+++++++++++++++");
                        print(state.transactions);
                        print(state.transactions.data);
                        print("++++++*******+++++state.transactions.data+++++++++++++++");
                        print(transactions);
                      },
                      child: Text(traductions.transactionsSeeAll),
                    ),
                  ]
                ],
              );
            }
          }
          // TransactionRecentsInitial => Liste pas encore chargée
          else {
            return const TransactionListLoadingWidget();
          }
        },
      ),
    );
  }
}
