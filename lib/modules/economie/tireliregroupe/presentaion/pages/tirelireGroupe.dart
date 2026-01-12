import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:pi_mobile_app/modules/economie/tirelire/presentation/pages/tirelire_widget.dart';

//import 'package:pi_mobile_app/shared/widgets/menu_actions_widget_arrow.dart';
import 'package:pi_mobile_app/shared/widgets/menu_actions_widget_none.dart';

import '../../../../../core/assets.dart';
import '../../../../../core/di.dart';
import '../../../../../core/router.dart';
import '../../../../../core/theme.dart';
import '../../../../../shared/widgets/cta_n_widget.dart';
import '../../../../../shared/widgets/cta_widget.dart';
import '../../../../../shared/widgets/input_text.dart';
import '../../../../../shared/widgets/list_item_title_sub_widget.dart';
import '../../../../../shared/widgets/menu_actions_widget_switch.dart';
import '../../../../../shared/widgets/my_page_container.dart';
import '../../../../../shared/widgets/my_page_container1.dart';
import '../../../../../shared/widgets/slider_widget.dart';
import '../../../../../shared/widgets/switch_widget.dart';
import '../../../../alias/presentation/bloc/alias_bloc.dart';
import '../../../../home/presentation/pages/home_tab_compte_more_menu.dart';
import '../../../../security/presentation/bloc/login/login_bloc.dart';

class TirelireGroupe extends StatelessWidget {
  //
  const TirelireGroupe({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    //
    AppLocalizations traductions = AppLocalizations.of(context)!;
    //
    AliasBloc aliasBloc = context.read<AliasBloc>();
    //
    String compte = context.read<LoginBloc>().getConnectedUser()!.reference();
    return MyPageContainer1(
        child:
            Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      // Le formulaire
      Expanded(
          child: SingleChildScrollView(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
                color: Themer.primaryLight,
                child: Column(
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
                    const Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Column(
                            // mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Row(
                                  // mainAxisSize: MainAxisSize.min,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: EdgeInsets.only(
                                          left: 15.0, right: 30.0, top: 20),
                                      child: Text(
                                        'Test : 1 Membre Groupe ',
                                      ),
                                    )
                                  ]),

                              Row(
                                // mainAxisSize: MainAxisSize.min,
                                mainAxisAlignment: MainAxisAlignment.start,
                                //crossAxisAlignment: CrossAxisAlignment.stretch,
                                children: [
                                  Padding(
                                    padding: EdgeInsets.only(
                                        right: 20.0, top: 0, bottom: 1),
                                    child: Text('75000  ',
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold)),
                                  ),
                                  Padding(
                                      padding: EdgeInsets.only(
                                          right: 35.0, top: 0, bottom: 1),
                                      child: Icon(
                                          Icons.collections_bookmark_sharp))
                                  // Text('to add'),
                                ],
                              ),
                              //  Icon(Icons.collections_bookmark_sharp),
                              // Text('to add'),
                            ],
                          ),
                          TirelireWidget(
                              start: "end", image: Images.tirelirePersoImage),
                        ]),


                    Padding(
                      //padding: const EdgeInsets.symmetric(horizontal: 16),
                      padding: const EdgeInsets.all(16),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          // Envoyer
                          CtaWidget(
                            image: Images.tirelireAjoutImage,
                            label: traductions.boutonAddTirelire,
                            action: () => AppRouter.push(
                                context, AppRouter.creerMembreTirelireGroupe),
                          ),

                          // Recevoir
                          CtaWidget(
                            image: Images.tirelireRetraitImage,
                            label: traductions.boutonRetraitTirelire,
                            action: () =>"",
                                // AppRouter.push(
                                // context, AppRouter.transactionReceive),
                          ),

                          // Plus
                          CtaWidget(
                            icon: const Icon(Icons.more_horiz, size: 30),
                            label: traductions.homeActionMore,
                            action: () =>"",
                            // {
                            //   showModalBottomSheet<void>(
                            //     context: context,
                            //     builder: (BuildContext context) {
                            //       return const HomeTabCompteMoreMenu();
                            //     },
                            //     isScrollControlled: true,
                            //   )
                            // },
                          ),
                        ],
                      ),
                    ),
                  ],
                )),
            const SizedBox(height: 15),
            const Row(
              // mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                      left: 20.0, top: 0, bottom: 1),
                  child: Text('Realisation  ',
                      style: TextStyle(
                          fontWeight: FontWeight.bold)),
                ),
                Padding(
                    padding: EdgeInsets.only(
                        right: 35.0, top: 0, bottom: 1),
                    child: Text("voir plus"))
                // Text('to add'),
              ],
            ),
            const Card(
              margin: EdgeInsets.all(15),
              // width: 600,
              // height: 300,

              color: Themer.neuralColor,
              child: Column(children: <Widget>[

                SliderWidget(),

              ]),
            ),
            const SizedBox(height: 5),
             const Row(
              // mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Padding(
                    padding: EdgeInsets.only(
                        top: 0, right: 5, left: 20, bottom: 5),
                    child: Text(
                      'Transferts automatiques  ',style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  )
                ]),

            const SizedBox(height: 5),
            Card(
              margin: const EdgeInsets.all(15),
              // width: 600,
              // height: 300,

              color: Themer.neuralColor,
              child: Column(children: <Widget>[
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      // Padding(
                      //   padding:  EdgeInsets.all( 5),
                      //   child: ImageIcon(
                      //       AssetImage(Images.iconsSetting)
                      //   ),
                      // ),
                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Container(
                          width: 45,
                          height: 45,
                          decoration: BoxDecoration(
                            shape: BoxShape.rectangle,
                            color: Theme.of(context).colorScheme.background,
                            borderRadius: const BorderRadius.all(Radius.circular(14.0)),
                          ),
                           child: Padding(
                            padding: const EdgeInsets.all(10),
                            child:
                            ImageIcon(
                              const AssetImage(Images.iconsSetting),
                              color: Theme.of(context).colorScheme.onBackground,
                              size: 25,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all( 5),
                        child: Text(
                          "  Fraction des dépenses      ",
                          style: Theme.of(context).textTheme.displayMedium,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only( right: 5),
                        child:SwitchWidget(),
                      ),
                    ]),
                // MenuActionsWidgetSwitch(
                //   items: [
                //     // Programmer un paiement
                //     MenuActionItemSwitch(
                //       Images.iconsSetting,
                //       "Fraction des dépenses",
                //       "",
                //       "",
                //           () => {
                //                  AppRouter.push(context, AppRouter.creerMembreTirelireGroupe),
                //           },
                //       iconSize: 20,
                //     ),
                //   ],
                // ),
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [

                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Container(
                          width: 45,
                          height: 45,
                          decoration: BoxDecoration(
                            shape: BoxShape.rectangle,
                            color: Theme.of(context).colorScheme.background,
                            borderRadius: const BorderRadius.all(Radius.circular(14.0)),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child:
                            ImageIcon(
                              const AssetImage(Images.tirelireImage),
                              color: Theme.of(context).colorScheme.onBackground,
                              size: 25,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all( 5),
                        child: Text(
                          "  Arrondi du coùt     ",
                          style: Theme.of(context).textTheme.displayMedium,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only( right: 5),
                        child:SwitchWidget(),
                      ),
                    ]),
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [

                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Container(
                          width: 45,
                          height: 45,
                          decoration: BoxDecoration(
                            shape: BoxShape.rectangle,
                            color: Theme.of(context).colorScheme.background,
                            borderRadius: const BorderRadius.all(Radius.circular(14.0)),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child:
                            ImageIcon(
                              const AssetImage(Images.iconTransactionSendByIban),
                              color: Theme.of(context).colorScheme.onBackground,
                              size: 25,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all( 5),
                        child: Text(
                          "  Arrondi du solde     ",
                          style: Theme.of(context).textTheme.displayMedium,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only( right: 5),
                        child:SwitchWidget(),
                      ),
                    ]),
                Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [

                      Padding(
                        padding: const EdgeInsets.all(10.0),
                        child: Container(
                          width: 45,
                          height: 45,
                          decoration: BoxDecoration(
                            shape: BoxShape.rectangle,
                            color: Theme.of(context).colorScheme.background,
                            borderRadius: const BorderRadius.all(Radius.circular(14.0)),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child:
                            ImageIcon(
                              const AssetImage(Images.tirelireImage),
                              color: Theme.of(context).colorScheme.onBackground,
                              size: 25,
                            ),
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all( 5),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              "Virement recurrent",
                                style: Theme.of(context).textTheme.displayMedium,
                            ),
                            Text(
                              '120%',
                              style: Theme.of(context).textTheme.labelLarge,
                            ),
                          ]),
                      ),
                      Padding(
                        padding: const EdgeInsets.only( right: 5),
                        child:SwitchWidget(),
                      ),
                    ]),


                ListTitleSubWiget(
                  items: [
                    // Programmer un paiement
                    MenuActionItemTitleSub(

                      "Virement recurrent",
                      "120%",

                          () => "",
                      //     {
                      //   AppRouter.push(context, AppRouter.tirelire),
                      // },

                    ),
                  ],
                ),

              ]),
            ),



          ],
        ),
      )),



    ])
        //ici
        );
  }
}
