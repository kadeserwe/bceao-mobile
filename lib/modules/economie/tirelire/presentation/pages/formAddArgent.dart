import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../core/assets.dart';
import '../../../../../core/di.dart';
import '../../../../../core/router.dart';
import '../../../../../core/theme.dart';
import '../../../../../shared/widgets/cta_n_widget.dart';
import '../../../../../shared/widgets/input_text.dart';
import '../../../../../shared/widgets/menu_actions_widget_arrow.dart';
import '../../../../../shared/widgets/my_page_container.dart';
import '../../../../alias/presentation/bloc/alias_bloc.dart';
import '../../../../alias/presentation/bloc/alias_event.dart';
import '../../../../security/presentation/bloc/login/login_bloc.dart';
class FormAddArgent extends StatelessWidget {
  //
  const FormAddArgent({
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
    return MyPageContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              BackButton(
                onPressed: () {
                  AppRouter.pop(context);
                },
              ),
               const Text(
                "Pas maintenant",
                 style: TextStyle(color:  Themer.primaryStroke,fontStyle: FontStyle.normal),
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
                  const SizedBox(height: 5.0),
                  // Sous titre de la page
                  Text(
                    "Ajouter de l'argent",
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                  const SizedBox(height: 5.0),
                  // Sous titre de la page
                  Text(
                    "Commencez à economiser maintenant",
                    style: Theme.of(context).textTheme.displaySmall,
                  ),

                  const SizedBox(height: 15),

                  const CustomTextInput(
                    keyboardType: TextInputType.number,
                    hintText: " Solde",
                    labelText: "Solde",

                  ),
                  //
                  const SizedBox(height: 32),


                ],
              ),
            ),
          ),
          Container(
            margin:  const EdgeInsets.all( 15),
            child: CtaNewWidget(
              width: 600,
              backgroundColor: Themer.amberColor,
              //amberColor,
              label: "Continue",
              icon:null ,
              action: () =>
                  AppRouter.push(
                  context, AppRouter.tirelireDetailargent),
            ),


          ),
        ],
      ),
    );
  }
}
