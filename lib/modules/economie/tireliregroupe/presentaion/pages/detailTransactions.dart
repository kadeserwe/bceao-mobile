import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../core/assets.dart';
import '../../../../../core/di.dart';
import '../../../../../core/router.dart';
import '../../../../../core/theme.dart';
import '../../../../../shared/widgets/cta_n_widget.dart';
import '../../../../../shared/widgets/cta_widget.dart';
import '../../../../../shared/widgets/deco_list_item_widget.dart';
import '../../../../../shared/widgets/input_text.dart';
import '../../../../../shared/widgets/list_item_widget.dart';
import '../../../../../shared/widgets/membre_list_item_widget.dart';
import '../../../../../shared/widgets/menu_actions_widget_arrow.dart';
import '../../../../../shared/widgets/my_page_container.dart';
import '../../../../../shared/widgets/my_page_container1.dart';
import '../../../../alias/presentation/bloc/alias_bloc.dart';
import '../../../../alias/presentation/bloc/alias_event.dart';
import '../../../../security/presentation/bloc/login/login_bloc.dart';
class DetailTransactions extends StatelessWidget {
  //
  const DetailTransactions({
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

               // child: Padding(
                //  padding: const EdgeInsets.all( 15),
                  child: IconButton(

                    icon:const Icon(Icons.file_copy_outlined),

                        onPressed: () {  AppRouter.push(
                      context, AppRouter.parametres); },
                  ),
               // ),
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




                   const SizedBox(height: 5.0),
               //   Sous titre de la page
                  SizedBox(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 15, top: 5,),
                      child: Text(
                        "Transactions",
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                    ),
                  ),
                  // const SizedBox(height: 5.0),
                  // Sous titre de la page


                  const SizedBox(height: 5),
                  const ListItemWidget(),


                  const SizedBox(height: 5),
                  SizedBox(
                    child: Row(
                      // mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(
                                left: 15.0),
                            child: Text(
                              ' 7 juin  ',style: Theme.of(context).textTheme.labelLarge,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(
                                right: 15.0),
                            child: Text(
                              '122365 ',style: Theme.of(context).textTheme.labelLarge,
                            ),
                          )
                        ]),
                  ),

                  Card(
                    margin: const EdgeInsets.all(15),
                    // width: 600,
                    // height: 300,

                    color: Themer.neuralColor,
                    child: Column(children: <Widget>[

                      DecoListItemWidget(),
                      DecoListItemWidget(),




                    ]),
                  ),


                  const SizedBox(height: 5),
                   SizedBox(
                    child: Row(
                      // mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Padding(
                            padding: EdgeInsets.only(
                                left: 15.0),
                            child: Text(
                              ' 7 juin  ',style: Theme.of(context).textTheme.labelLarge,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(
                                 right: 15.0),
                            child: Text(
                              '122365 ',style: Theme.of(context).textTheme.labelLarge,
                            ),
                          )
                        ]),
                  ),

                  const Card(
                    margin: EdgeInsets.all(15),
                    // width: 600,
                    // height: 300,

                    color: Themer.neuralColor,
                    child: Column(children: <Widget>[

                      DecoListItemWidget(),
                      DecoListItemWidget(),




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
