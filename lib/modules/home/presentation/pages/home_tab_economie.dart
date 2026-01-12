import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:pi_mobile_app/core/theme.dart';
import 'package:pi_mobile_app/shared/widgets/cta_n_widget.dart';

import '../../../../core/assets.dart';
import '../../../../core/router.dart';
import '../../../../shared/widgets/cta_widget.dart';
import '../../../compte/presentation/pages/solde_widget.dart';
import '../../../economie/presentation/pages/economie_widget.dart';
import '../../../transactions/presentation/pages/transaction_recents/transaction_recents_widget.dart';
import 'home_tab_compte_more_menu.dart';

class HomeTabEconomie extends StatelessWidget {
  //
  const HomeTabEconomie({Key? key}) : super(key: key);

  final List<Widget> widgets = const [];

  @override
  Widget build(BuildContext context) {
    AppLocalizations traductions = AppLocalizations.of(context)!;
    //
    return RefreshIndicator(
      color: Colors.white,
      backgroundColor: Colors.blue,
      onRefresh: () async {},
      child: ListView(
        children: [
          // Home Page Fixed Design

          Card(
              color:  Themer.primaryLight,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [

                  Container(
                    //height: 50.0,
                   // width: 1000.0,
                   // margin: const EdgeInsets.symmetric(horizontal: 15),
                    margin:  const EdgeInsets.all( 15),
                    color:  Themer.primaryLight,
                    child: const EconomieWidget(),
                  ),


                  Container(
                  //  color: Colors.white,
                    height: 70.0,
                    width: 1000.0,
                    color:  Themer.neuralColor,

                    child: ListTile(
                      title:  InkWell(child: Text("un moyen simple et  ")),
                      subtitle: Text("rapide pour economie"),
                      trailing: CtaNewWidget(
                        width: 90,
                        //image: Images.arrowDown,
                        backgroundColor: Themer.amberColor,
                        label: traductions.boutonNouveau,
                        action: () => AppRouter.push(
                            context, AppRouter.economieNew),
                      ),

                    ),
                  ),
                  // const Divider(
                  //   height: 2,
                  //   color: Colors.black12,
                  // ),





                ],
              )),

          // Separateur
          const SizedBox(height: 10),
          // Home Page Widgets
          // Version
        ],
      ),
    );
  }
}
