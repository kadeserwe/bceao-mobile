import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:pi_mobile_app/modules/economie/presentation/pages/test.dart';
import 'package:pi_mobile_app/modules/economie/tirelire/presentation/pages/Twidget.dart';
import 'package:pi_mobile_app/modules/economie/tirelire/presentation/pages/tirelire_widget.dart';

import '../../../../../core/assets.dart';
import '../../../../../core/di.dart';
import '../../../../../core/router.dart';
import '../../../../../core/theme.dart';
import '../../../../../shared/widgets/cta_n_widget.dart';
import '../../../../../shared/widgets/cta_widget.dart';
//import '../../../../../shared/widgets/menu_actions_widget.dart';
//import '../../../../../shared/widgets/menu_actions_widget_arrow.dart';
//import '../../../../../shared/widgets/menu_actions_widget_icons.dart';
import '../../../../../shared/widgets/input_text.dart';
import '../../../../../shared/widgets/menu_actions_widget_icons.dart';
import '../../../../../shared/widgets/my_page_container.dart';
import '../../../../../shared/widgets/my_page_container1.dart';
import '../../../../../shared/widgets/switch_widget.dart';
import '../../../../alias/presentation/bloc/alias_bloc.dart';
import '../../../../security/presentation/bloc/login/login_bloc.dart';
import '../../../../security/presentation/pages/login/login_form.dart';
import '../../../presentation/pages/economie_widget.dart';
class AccueilTirelire extends StatefulWidget {
  //
  const AccueilTirelire({
    super.key,
  });

  @override
  State<AccueilTirelire> createState() => _AccueilTirelireState();
}

class _AccueilTirelireState extends State<AccueilTirelire> {
 final monController =TextEditingController();
 String titreTirelire="Personnaliser";
   late  Color backgroundColor=Themer.neuralColor;
 late  Color backgroundColorBT=Themer.primaryLight;
 late  Color backgroundColorBT1=Themer.primaryLight;
 late  Color backgroundColorBT2=Themer.primaryLight;
 late  Color backgroundColorBT3=Themer.primaryLight;
 late  Color backgroundColorBT4=Themer.primaryLight;


  @override
  void initState() {

    monController.addListener(_testControllerValue);
    super.initState();
  }

  @override
  void dispose() {
    monController.dispose();
    super.dispose();
  }
  void _testControllerValue(){
     setState(() {
       titreTirelire=(monController.text==""? titreTirelire:monController.text);

       if(monController.text!=""){
         backgroundColor= Themer.primaryLight;
       }else if(monController.text==""){
         titreTirelire="Personnaliser";
         backgroundColor= Themer.neuralColor;
       }
     });

  }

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
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
      // Le formulaire
      Expanded(
      child: SingleChildScrollView(

      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.stretch,

        children: [

          Container(

              color:  Themer.primaryLight,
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

                  const TirelireWidget(start: "start",image: Images.tirelireImage,),



                  Row(
                    // mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(
                            left: 20.0, top: 0, bottom: 10),
                        child: Text(titreTirelire,
                            style: TextStyle(
                                fontWeight: FontWeight.bold)),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(
                            right: 35.0, top: 0, bottom: 10),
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
                            child: ImageIcon(
                             const AssetImage(Images.iconTransactionSendByAlias),
                           color: Theme.of(context).colorScheme.onBackground,
                             size:  30,
                                      ),
                                    ),
                                  ),
                      )

                      // Text('to add'),
                    ],
                  ),


                ],
              )
          ),

          const SizedBox(height: 10),
        Container(
          margin:   EdgeInsets.all( 15),
          child:  CustomTextInput(
            controller: monController ,

              hintText: " Nommez votre tirelire",
              labelText: "Nommez votre tirelire",

            )),

        //  ),


         // LoginForm(localisation: localisation),
          const SizedBox(height: 5),
        Container(
          margin:  const EdgeInsets.all( 5),
          child:
          Row(
           // margin:  const EdgeInsets.all( 15),

            // margin:  const EdgeInsets.all( 0),
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Montant

              //const AssetImage(Images.homeFooterTransfer),

              CtaNewWidget(
                width: 70,
                backgroundColor: backgroundColorBT,
                label: traductions.boutonVacances,
                icon:null ,
                action: () =>
                {
                  setState(() {
                   // backgroundColorBT.
                    backgroundColorBT = Themer.successColor;
                    backgroundColorBT1=Themer.primaryLight;
                     backgroundColorBT2=Themer.primaryLight;
                    backgroundColorBT3=Themer.primaryLight;
                     backgroundColorBT4=Themer.primaryLight;
                  })
                  ,

                }   // AppRouter.push(
                    // context, AppRouter.economieNew),
              ),
              CtaNewWidget(
                width: 65,
                backgroundColor: backgroundColorBT1,
                label: traductions.boutonEpargene,
                icon:null ,
                action: () =>{
                  setState(() {
                    backgroundColorBT1 = Themer.successColor;
                    backgroundColorBT=Themer.primaryLight;
                    backgroundColorBT2=Themer.primaryLight;
                    backgroundColorBT3=Themer.primaryLight;
                    backgroundColorBT4=Themer.primaryLight;
                  })
                  ,

                },
              ),
              CtaNewWidget(
                width: 60,
                backgroundColor: backgroundColorBT2,
                label: traductions.boutonCadeau,
                icon:null ,
                action: () => {
                  setState(() {
                    backgroundColorBT2 = Themer.successColor;
                    backgroundColorBT1=Themer.primaryLight;
                    backgroundColorBT=Themer.primaryLight;
                    backgroundColorBT3=Themer.primaryLight;
                    backgroundColorBT4=Themer.primaryLight;
                  })
                  ,

                },
              ),
              CtaNewWidget(
                width: 70,
                backgroundColor: backgroundColorBT3,
                icon:null ,
                label: traductions.boutonEducation,
                action: () => {
                  setState(() {
                    backgroundColorBT3 = Themer.successColor;
                    backgroundColorBT1=Themer.primaryLight;
                    backgroundColorBT2=Themer.primaryLight;
                    backgroundColorBT=Themer.primaryLight;
                    backgroundColorBT4=Themer.primaryLight;
                  })
                  ,

                },
              ),

            ],


          )),
          const SizedBox(height: 3),
        Container(
          margin:  const EdgeInsets.only( left: 20),
          child:
          Row(
            // margin:  const EdgeInsets.all( 15),

            // margin:  const EdgeInsets.all( 0),
            mainAxisAlignment: MainAxisAlignment.start,
          //  crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Montant

              //const AssetImage(Images.homeFooterTransfer),

              CtaNewWidget(
                width: 80,
                backgroundColor: backgroundColorBT4,
                label: traductions.boutonJourpluvieux,
                icon:null ,
                action: () => {
                  setState(() {
                    backgroundColorBT4 = Themer.successColor;
                    backgroundColorBT1=Themer.primaryLight;
                    backgroundColorBT2=Themer.primaryLight;
                    backgroundColorBT3=Themer.primaryLight;
                    backgroundColorBT=Themer.primaryLight;
                  })
                  ,

                },
              ),





            ],


          )),









        ],
      ),
      )
      ),
          // const Expanded(
          //   child: SizedBox(),
          // ),

          Container(
             margin:  const EdgeInsets.all( 15),
            child: CtaNewWidget(
              width: 600,
              backgroundColor: backgroundColor,
              //Themer.neuralColor,
              //amberColor,
              label: "Continue",
              icon:null ,
              action: () => AppRouter.push(
                  context, AppRouter.tirelireAddargent),
            ),


          ),
        ]
      )
      //ici
    );
  }
}
