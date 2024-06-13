import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:pi_mobile_app/core/router.dart';

import '../../../../../core/di.dart';
import '../../../../../shared/widgets/my_page_container.dart';
import '../../../domain/models/transaction.dart';
import '../../bloc/transaction_details/transaction_details_bloc.dart';
import '../../bloc/transaction_details/transaction_details_state.dart';
import 'transaction_detail_page_detail.dart';
import 'transaction_details_page_actions.dart';
import 'transaction_details_page_header.dart';

class TransactionDetailsPage extends StatelessWidget {
  ///
  const TransactionDetailsPage({
    super.key,
    required this.transaction,
  });

  final Transaction transaction;

  @override
  Widget build(BuildContext context) {
    TransactionDetailsBloc transactionDetailsBloc = TransactionDetailsBloc(
      Di.getTransactionInputPort(),
      transaction,
    );

    AppLocalizations traductions = AppLocalizations.of(context)!;

    //
    return BlocProvider<TransactionDetailsBloc>(
      create: (_) => transactionDetailsBloc,
      child: BlocBuilder<TransactionDetailsBloc, TransactionDetailsState>(
        builder: (context, state) {
          // if (state is TransactionDetailsSuccessState) {
          //   imgFilePath = state.transaction.ticketDeCaisse;
          // } else if (state is LoadTicketSuccessState) {
          //   imgFilePath = state.imagePath;
          // } else if (state is AddCategorieSuccessState) {
          //   transactionLocal.categorie = state.categorie;
          // }
          Transaction transaction = state.transaction;
          return MyPageContainer(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    BackButton(
                      onPressed: () {
                        AppRouter.pushReplacement(context, AppRouter.home);
                      },
                    ),
                  ],
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: ListView(
                      children: [
                        // Header: client details
                        TransactionDetailsPageHeader(
                          transaction: transaction,
                        ),

                        const SizedBox(height: 16),

                        // Buttons actions
                        TransactionDetailsPageActions(transaction: transaction),

                        const SizedBox(height: 10),

                        // Note
                        TransactionDetailsPageDetail(
                          label: _motif(
                            transaction,
                            traductions,
                          ),
                        ),

                        const SizedBox(height: 10),

                        // Reçu du paiement
                        TransactionDetailsPageDetail(
                          label: traductions.transactionDetailsRecuPaiement,
                          actionIcon: Icons.file_download_outlined,
                          actionText: traductions.transactionDetailsTelecharger,
                          actionFunction: () => "",
                        ),

                        const SizedBox(height: 10),

                        // Details client
                        Card(
                          child: Column(
                            children: [
                              //  Nom du client
                              TransactionDetailsPageDetail(
                                label: transaction.sens == TransactionSens.debit
                                    ? traductions.transactionDetailsPayeLabel
                                    : traductions.transactionDetailsPayeurLabel,
                                description: transaction.clientNom,
                              ),

                              // Pays du client
                              TransactionDetailsPageDetail(
                                label: traductions.transactionDetailsPays,
                                description: transaction.clientPays,
                              ),

                              // End 2 End Id
                              TransactionDetailsPageDetail(
                                label: traductions.transactionDetailsReference,
                                description: transaction.endToEndId,
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 10),

                        const SizedBox(height: 10),

                        // Autres
                        Card(
                          child: Column(
                            children: [
                              // Catégorie
                              TransactionDetailsPageDetail(
                                label: traductions.transactionDetailsCategorie,
                                action: TextButton(
                                  child: const Text("categorie"),
                                  onPressed: () => "",
                                ),
                              ),

                              // Ticket de caisse
                              TransactionDetailsPageDetail(
                                label: traductions.transactionDetailsTicket,
                                action: TextButton(
                                  child: const Text("ticket"),
                                  onPressed: () => "",
                                ),
                              ),

                              // Exclure de l'ana..
                              TransactionDetailsPageDetail(
                                label: traductions.transactionDetailsAnalytique,
                                action: Switch(
                                  value: false,
                                  onChanged: (value) => "",
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(height: 10),

                        // Poser une question
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  String _motif(Transaction transaction, AppLocalizations traductions) {
    if (transaction.motif != null) {
      return transaction.motif!;
    } //
    else {
      if (transaction.sens == TransactionSens.credit) {
        return traductions.transactionDetailsMotifCredit;
      } else {
        return traductions.transactionDetailsMotifDebit;
      }
    }
  }
}
