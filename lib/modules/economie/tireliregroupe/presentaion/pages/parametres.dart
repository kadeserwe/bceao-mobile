import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:pi_mobile_app/core/theme.dart';
import 'package:pi_mobile_app/shared/widgets/cta_n_widget.dart';

import '../../../../../core/router.dart';
import '../../../../../shared/widgets/deco_list_item_widget.dart';
import '../../../../../shared/widgets/list_item_widget.dart';
import '../../../../../shared/widgets/my_page_container1.dart';
import '../../../../../shared/widgets/switch_widget.dart';
import '../../../presentation/pages/economie_widget.dart';

class Parametres extends StatelessWidget {
  //
  const Parametres({Key? key}) : super(key: key);

  final List<Widget> widgets = const [];

  @override
  Widget build(BuildContext context) {
    TextEditingController _controller = new TextEditingController();
    _controller.text = 'Mise';
    //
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
                        "Parametres",
                        style: Theme.of(context).textTheme.titleSmall,
                      ),
                    ),
                  ),



                  const SizedBox(height: 5),

                  Padding(
                    padding: const EdgeInsets.all(15.0),
                    child: TextField (
                      keyboardType: TextInputType.text,
                     // enabled: false,
                      style: Theme.of(context).textTheme.displayLarge,
                      controller: _controller,
                      decoration:  InputDecoration(

                        // prefixIcon: Padding(
                        //   padding: EdgeInsets.all(8.0),
                        //   child: Text(''
                        //
                        //   ),
                        // ),

                        suffix: Text('20000',style: Theme.of(context).textTheme.labelLarge, ),
                        //filled: true,
                        border: InputBorder.none,
                     //  labelText: Text("efefef")
                        //  hintText: "Recherche",
                      //   hintStyle: Theme.of(context)
                      //       .textTheme
                      //       .displayMedium! //
                      //       .copyWith(color: Themer.neural03Color),
                       ),
                      onChanged: (value) {
                        // contactBloc.add(ContactSearchEvent(value));
                      },
                      onSubmitted: (value) {
                        //  logger.i('search $value');
                      },
                    ),
                  ),



                  SizedBox(
                    width: 200,
                    height: 85,
                    child:  Card(
                      margin: const EdgeInsets.all(15),
                      // width: 600,
                      // height: 300,

                      color: Themer.neuralColor,

                      child: Column(children: <Widget>[
                        Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all( 5),
                                child: Text(
                                  " Periodicité      ",
                                  style: Theme.of(context).textTheme.displayLarge,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(  5),
                                child: CtaNewWidget(
                                  width: 100,
                                  backgroundColor: Themer.neuralColor,
                                  foregroundColor: Themer.primaryStroke,

                                  //amberColor,

                                  label: " ",
                                  // icon:null,
                                  icon: const Icon(Icons.calendar_month_rounded, color: Themer.primaryStroke),

                                  action: () =>
                                      AppRouter.push(
                                          context, AppRouter.tirelireDetailargent),
                                ),
                              ),
                            ])


                      ]),
                    ),
                  ),

                 SizedBox(
                    width: 200,
                    height: 85,
                     child:  Card(
                    margin: const EdgeInsets.all(15),
                    // width: 600,
                    // height: 300,

                    color: Themer.neuralColor,

                      child: Column(children: <Widget>[
                        Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all( 5),
                                child: Text(
                                  " Date premier tirage       ",
                                  style: Theme.of(context).textTheme.displayLarge,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(  5),
                                child: CtaNewWidget(
                                  width: 100,
                                  backgroundColor: Themer.neuralColor,
                                  foregroundColor: Themer.primaryStroke,

                                  //amberColor,


                                  // icon:null,
                                  icon: const Icon(Icons.calendar_month_rounded, color: Themer.primaryStroke),
                                  label: "definir",
                                  action: () =>
                                      AppRouter.push(
                                          context, AppRouter.tirelireDetailargent),
                                ),
                              ),
                            ])


                      ]),
                    ),
                  ),


                  SizedBox(
                    width: 200,
                    height: 85,
                    child:  Card(
                      margin: const EdgeInsets.all(15),
                      // width: 600,
                      // height: 300,

                      color: Themer.neuralColor,

                      child: Column(children: <Widget>[
                        Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all( 5),
                                child: Text(
                                  "  Tirage au sort       ",
                                  style: Theme.of(context).textTheme.displayLarge,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only( right: 5),
                                child:SwitchWidget(),
                              ),
                            ])


                      ]),
                    ),
                  ),
                  SizedBox(
                    width: 200,
                    height: 85,
                    child:  Card(
                      margin: const EdgeInsets.all(15),
                      // width: 600,
                      // height: 300,

                      color: Themer.neuralColor,

                      child: Column(children: <Widget>[
                        Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Padding(
                                padding: const EdgeInsets.all( 5),
                                child: Text(
                                  "  Masquer le bénéficiaire      ",
                                  style: Theme.of(context).textTheme.displayLarge,
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.only( right: 5),
                                child:SwitchWidget(),
                              ),
                            ])


                      ]),
                    ),
                  ),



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
