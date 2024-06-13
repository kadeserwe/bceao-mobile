import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../core/theme.dart';
import '../../../../../shared/widgets/input_text.dart';
import '../../../domain/models/transaction_search.dart';
import 'transaction_search_filter_page.dart';

class TransactionSearchPageOptions extends StatefulWidget {
  // Renvoi les paramètres de filtre définis par l'utilisateur
  final ValueChanged<TransactionSearch> onChanged;
  //
  const TransactionSearchPageOptions({
    Key? key,
    required this.onChanged,
  }) : super(key: key);

  @override
  TransactionSearchPageOptionsState createState() =>
      TransactionSearchPageOptionsState();
}

class TransactionSearchPageOptionsState
    extends State<TransactionSearchPageOptions> {
  TransactionSearch transactionSearch = TransactionSearch();

  @override
  Widget build(BuildContext context) {
    AppLocalizations traductions = AppLocalizations.of(context)!;
    //
    return Row(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Champ de recherche
        Expanded(
          child: CustomTextInput(
            textInputAction: TextInputAction.search,
            onChange: (value) {
              transactionSearch.keyWord = value;
              widget.onChanged(transactionSearch);
            },
            hintText: traductions.transactionSearchInputSearchHint,
            preffix: const Icon(
              Icons.search,
              size: 18,
            ),
          ),
        ),
        //
        const SizedBox(
          width: 12,
        ),
        // Option de filtrage
        FloatingActionButton.small(
          onPressed: () => {
            showModalBottomSheet<void>(
              context: context,
              builder: (BuildContext context) {
                return TransactionSearchFilterPage(
                  previousTransactionFilter: transactionSearch.filter,
                  onChanged: (value) {
                    transactionSearch.filter = value;
                    widget.onChanged(transactionSearch);
                  },
                );
              },
              backgroundColor: Colors.transparent,
              isScrollControlled: true,
            ).then((value) => {})
          },
          elevation: 0,
          heroTag: 'filter',
          child: const Icon(
            Icons.filter_list_outlined,
            color: Themer.whiteColor,
            size: 22,
          ),
        ),
      ],
    );
  }
}
