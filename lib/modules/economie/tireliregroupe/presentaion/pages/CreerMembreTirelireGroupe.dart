import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../core/assets.dart';
import '../../../../../core/di.dart';
import '../../../../../core/router.dart';
import '../../../../../core/theme.dart';
import '../../../../../shared/widgets/cta_n_widget.dart';
import '../../../../../shared/widgets/input_text.dart';
import '../../../../../shared/widgets/membre_list_item_widget.dart';
import '../../../../../shared/widgets/menu_actions_widget_arrow.dart';
import '../../../../../shared/widgets/my_page_container.dart';
import '../../../../../shared/widgets/my_page_container1.dart';
import '../../../../alias/presentation/bloc/alias_bloc.dart';
import '../../../../alias/presentation/bloc/alias_event.dart';
import '../../../../security/presentation/bloc/login/login_bloc.dart';
class CreerMembreTirelireGroupe extends StatelessWidget {
  //
  const CreerMembreTirelireGroupe({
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
      child: Column(
        //crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              BackButton(
                onPressed: () {
                  AppRouter.pop(context);
                },
              ),
               SizedBox(

                child: Padding(
                  padding: const EdgeInsets.all( 15),
                  child: CtaNewWidget(
                    width: 90,
                    backgroundColor: Themer.amberColor,
                    //amberColor,
                    label: "Ajouter",
                    icon:const Icon(Icons.add),
                    action: () =>

                        AppRouter.push(
                            context, AppRouter.tirelireDetailargent),
                  ),
                ),
              ),
            ],
          ),

          // Le formulaire
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Titre de la page

                  //
                  //  const SizedBox(height: 5.0),
                  // Sous titre de la page
                  SizedBox(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 15, top: 5,),
                      child: Text(
                        "Membres",
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                    ),
                  ),
                  // const SizedBox(height: 5.0),
                  // Sous titre de la page
                  SizedBox(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 15, top: 0,),
                      child: Text(
                        "Actifs",
                        style: Theme.of(context).textTheme.displayMedium,
                       // style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                  ),

                  const SizedBox(height: 5),


                  Card(
                    margin: const EdgeInsets.all(15),
                    // width: 600,
                    // height: 300,

                    color: Themer.neuralColor,
                    child: Column(children: <Widget>[

                      MembreListItemWidget(),
                      MembreListItemWidget(),




                    ]),
                  ),


                  const SizedBox(height: 5),
                  SizedBox(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 15, top: 0,),
                      child: Text(
                        "En attente",
                        style: Theme.of(context).textTheme.displayMedium,
                        // style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                  ),

                  const Card(
                    margin: EdgeInsets.all(15),
                    // width: 600,
                    // height: 300,

                    color: Themer.neuralColor,
                    child: Column(children: <Widget>[




                      MembreListItemWidget(),




                    ]),
                  ),


                ],
              ),
            ),
          ),

        ],
      ),
    );
  }
}
