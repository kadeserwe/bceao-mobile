import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../core/di.dart';
import '../../../../../shared/widgets/my_page_container.dart';
import '../../../../alias/domain/models/alias.dart';
import '../../../../alias/presentation/bloc/alias_bloc.dart';
import '../../../../alias/presentation/bloc/alias_state.dart';
import '../../../../config/adapters/ui/bloc/config_bloc.dart';
import '../../../domain/models/transaction.dart';
import '../../bloc/transaction_search/transaction_search_bloc.dart';
import '../../bloc/transaction_search/transaction_search_event.dart';
import '../../bloc/transaction_search/transaction_search_state.dart';
import '../transaction_list_loading_widget.dart';
import 'transaction_search_page_liste.dart';
import 'transaction_search_page_options.dart';

class TransactionSearchPage extends StatelessWidget {
  ///
  const TransactionSearchPage({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    AppLocalizations traductions = AppLocalizations.of(context)!;

    // Donneés de filtrage
    String? keyWord;
    String? categorie;
    String? sens;
    DateTime? dateDebut;
    DateTime? dateFin;

    //
    List<Transaction> transactions = [];
    int page = 1;

    // Config BLOC
    final configBloc = context.read<ConfigBloc>();

    // Compte numéro
    Alias alias = (context.read<AliasBloc>().state as AliasExistState).alias;

    // Recents transactions bloc
    TransactionSearchBloc transactionsBloc = TransactionSearchBloc(
      configBloc,
      Di.getTransactionInputPort(),
    )..add(TransactionSearchListEvent(
        compte: alias.compte,
        transactions: transactions,
      ));

    // A la pagination
    late ScrollController scrollController;
    scrollController = ScrollController()
      ..addListener(() {
        if (scrollController.position.pixels ==
            scrollController.position.maxScrollExtent) {
          transactionsBloc.add(TransactionSearchListEvent(
            compte: alias.compte,
            transactions: transactions,
            page: page,
            keyWord: keyWord,
            categorie: categorie,
            sens: sens,
            dateDebut: dateDebut,
            dateFin: dateFin,
          ));
        }
      });

    return Scaffold(
      // Pour avoir le bouton de retour
      appBar: AppBar(),
      //
      body: BlocProvider<TransactionSearchBloc>(
        create: (_) => transactionsBloc,
        child: MyPageContainer(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Title
              Text(
                traductions.transactionSearchTitle,
                style: Theme.of(context).textTheme.titleSmall,
              ),
              const SizedBox(
                height: 16.0,
              ),

              // Search widget
              TransactionSearchPageOptions(
                onChanged: (value) {
                  transactionsBloc.add(TransactionSearchListEvent(
                    compte: alias.compte,
                    transactions: transactions,
                    keyWord: value.keyWord,
                    categorie: value.filter?.categorie,
                    sens: value.filter?.sens,
                    dateDebut: value.filter?.dateDebut,
                    dateFin: value.filter?.dateFin,
                  ));
                },
              ),

              //
              const SizedBox(
                height: 30.0,
              ),

              // Liste Transaction
              BlocBuilder<TransactionSearchBloc, TransactionSearchState>(
                  bloc: transactionsBloc,
                  builder: (context, state) {
                    // La liste est actualisé à la reception
                    // d'un [TransactionSearchListState]
                    // Lorsqu'une nouvelle liste est en cours de chargement
                    // et qu'il existe déjà des données sur la vue
                    // on affiche pas le skeleton sinon il est affiché
                    if (state is TransactionSearchListState) {
                      keyWord = state.keyWord;
                      categorie = state.categorie;
                      sens = state.sens;
                      dateDebut = state.dateDebut;
                      dateFin = state.dateFin;
                      transactions = state.transactions.data;
                      page = int.parse(state.transactions.meta.next ?? '0');

                      // liste des transactions
                      return TransactionSearchPageListe(
                        transactions: transactions,
                        scrollController: scrollController,
                      );
                    } //
                    else {
                      return const TransactionListLoadingWidget();
                    }
                  }),
            ],
          ),
        ),
      ),
    );
  }
}
