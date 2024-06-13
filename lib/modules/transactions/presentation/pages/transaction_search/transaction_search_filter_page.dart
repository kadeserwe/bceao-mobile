import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../../core/theme.dart';
import '../../../../../shared/widgets/my_page_container.dart';
import '../../../../../shared/widgets/select_daterange.dart';
import '../../../domain/models/transaction.dart';
import '../../../domain/models/transaction_filter.dart';

class TransactionSearchFilterPage extends StatefulWidget {
  final TransactionFilter? previousTransactionFilter;
  // Renvoi les paramètres de filtre
  final ValueChanged<TransactionFilter> onChanged;

  const TransactionSearchFilterPage({
    Key? key,
    required this.onChanged,
    this.previousTransactionFilter,
  }) : super(key: key);

  @override
  TransactionSearchFilterPageState createState() =>
      TransactionSearchFilterPageState();
}

class TransactionSearchFilterPageState
    extends State<TransactionSearchFilterPage> {
  TransactionFilter transactionFilter = TransactionFilter();

  List<Map<String, dynamic>> sensChoise = [];

  @override
  void initState() {
    super.initState();
    setState(() {
      transactionFilter =
          widget.previousTransactionFilter ?? TransactionFilter();
      sensChoise = [
        {
          'sens': TransactionSens.credit.name,
          'icon': Icons.arrow_back,
          'isSelect': transactionFilter.sens == TransactionSens.credit.name
              ? true
              : false,
        },
        {
          'sens': TransactionSens.debit.name,
          'icon': Icons.arrow_forward,
          'isSelect': transactionFilter.sens == TransactionSens.debit.name
              ? true
              : false,
        },
      ];
    });
  }

  // A chaque nouvelle selection du sens
  void _onSelectSensChange(bool isSelect, String sens) {
    var find = sensChoise.firstWhere((el) => el['sens'] == sens);
    if (isSelect) {
      for (var el in sensChoise) {
        if (el == find) {
          setState(() {
            el['isSelect'] = isSelect;
            transactionFilter.sens = el['sens'];
          });
        } else {
          setState(() {
            el['isSelect'] = !isSelect;
          });
        }
      }
    } else {
      if (find['isSelect']) {
        setState(() {
          find['isSelect'] = isSelect;
          transactionFilter.sens = null;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    AppLocalizations traductions = AppLocalizations.of(context)!;
    //
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.9,
      child: DecoratedBox(
        decoration: ShapeDecoration(
          color: Theme.of(context).colorScheme.background,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        ),
        child: MyPageContainer(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // AppBar
              const SizedBox(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  // Bouton retour
                  BackButton(
                    onPressed: () => context.pop(),
                  ),
                  // Bouton appliquer
                  TextButton(
                    onPressed: () {
                      widget.onChanged(transactionFilter);
                      context.pop();
                    },
                    child: Text(
                        traductions.transactionSearchInputFilterBtnAppliquer),
                  ),
                ],
              ),
              const SizedBox(
                height: 10.0,
              ),

              /// Title
              Text(
                traductions.transactionSearchInputFilterTitle,
                style: Theme.of(context).textTheme.titleSmall,
              ),
              //
              const SizedBox(
                height: 20,
              ),

              // Filter option
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Plage de dates
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // Subtitle
                          Text(
                            traductions.transactionSearchInputFilterDateTitle,
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          //
                          const SizedBox(
                            height: 20,
                          ),
                          // Card de selection
                          Card(
                            child: ListTile(
                              onTap: () {
                                SelectDateRange.show(
                                  context: context,
                                  title: traductions
                                      // ignore: lines_longer_than_80_chars
                                      .transactionSearchInputFilterDateSelectTitle,
                                ).then((value) {
                                  if (value != null) {
                                    setState(() {
                                      transactionFilter.dateDebut = value.start;
                                      transactionFilter.dateFin = value.end;
                                    });
                                  }
                                });
                              },
                              leading: Container(
                                width: 45,
                                height: 45,
                                decoration: BoxDecoration(
                                  shape: BoxShape.rectangle,
                                  color:
                                      Theme.of(context).colorScheme.background,
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(14.0)),
                                ),
                                child: const Icon(
                                  Icons.calendar_month_outlined,
                                ),
                              ),
                              title: Text(
                                  traductions
                                      .transactionSearchInputFilterDateSubTitle,
                                  style: Theme.of(context)
                                      .textTheme
                                      .headlineSmall),
                              subtitle: Text(
                                traductions
                                    .transactionSearchInputFilterDateRange(
                                        transactionFilter.dateDebut != null
                                            ? DateFormat('d MMM').format(
                                                transactionFilter.dateDebut!)
                                            : '',
                                        transactionFilter.dateFin != null
                                            ? DateFormat('d MMM').format(
                                                transactionFilter.dateFin!)
                                            : ''),
                                style: Theme.of(context).textTheme.displaySmall,
                              ),
                              trailing: Icon(
                                Platform.isIOS
                                    ? Icons.arrow_forward_ios
                                    : Icons.arrow_forward,
                                size: 18,
                              ),
                            ),
                          ),
                        ],
                      ),

                      // Catégories - sens
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // subTile
                          Text(
                            traductions
                                .transactionSearchInputFilterCategoriesTitle,
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          //
                          const SizedBox(
                            height: 20,
                          ),
                          //
                          Card(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: sensChoise.map<Widget>((sens) {
                                return ListTile(
                                  onTap: () => _onSelectSensChange(
                                      !sens['isSelect'], sens['sens']),
                                  title: Row(
                                    children: [
                                      Container(
                                        width: 20,
                                        height: 20,
                                        decoration: ShapeDecoration(
                                          color: sens['isSelect']
                                              ? Theme.of(context).primaryColor
                                              : Colors.transparent,
                                          shape: RoundedRectangleBorder(
                                            side: BorderSide(
                                              width: 0.50,
                                              strokeAlign:
                                                  BorderSide.strokeAlignCenter,
                                              color: sens['isSelect']
                                                  ? Theme.of(context)
                                                      .primaryColor
                                                  : Themer.neural04Color,
                                            ),
                                            borderRadius:
                                                BorderRadius.circular(6),
                                          ),
                                        ),
                                        child: sens['isSelect']
                                            ? const Icon(
                                                Icons.check,
                                                size: 16,
                                                color: Colors.white,
                                              )
                                            : null,
                                      ),
                                      const SizedBox(
                                        width: 12,
                                      ),
                                      Container(
                                        width: 45,
                                        height: 45,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.rectangle,
                                          color: Theme.of(context)
                                              .colorScheme
                                              .background,
                                          borderRadius: const BorderRadius.all(
                                              Radius.circular(14.0)),
                                        ),
                                        child: Icon(
                                          sens['icon'],
                                        ),
                                      ),
                                      const SizedBox(
                                        width: 12,
                                      ),
                                      Text(
                                        sens['sens'] ==
                                                TransactionSens.debit.name
                                            ? traductions
                                                // ignore: lines_longer_than_80_chars
                                                .transactionSearchInputFilterCategoriesSensPayes
                                            : traductions
                                                // ignore: lines_longer_than_80_chars
                                                .transactionSearchInputFilterCategoriesSensRecus,
                                        style: Theme.of(context)
                                            .textTheme
                                            .headlineSmall,
                                      ),
                                    ],
                                  ),
                                );
                              }).toList(),
                            ),
                          ),
                        ],
                      ),
                      //
                      const SizedBox(
                        height: 20,
                      ),

                      // Catégories
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
