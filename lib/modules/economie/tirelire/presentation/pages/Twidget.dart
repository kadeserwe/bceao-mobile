// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:flutter_gen/gen_l10n/app_localizations.dart';
//
// import '../../../../../core/assets.dart';
// import '../../../../../core/di.dart';
// import '../../../../alias/domain/models/alias.dart';
// import '../../../../alias/presentation/bloc/alias_bloc.dart';
// import '../../../../alias/presentation/bloc/alias_state.dart';
// import '../../../../compte/presentation/bloc/solde/solde_bloc.dart';
// import '../../../../compte/presentation/bloc/solde/solde_event.dart';
// import '../../../../compte/presentation/bloc/solde/solde_state.dart';
// import '../../../../config/adapters/ui/bloc/config_bloc.dart';
// import '../../../../config/adapters/ui/bloc/config_state.dart';
// import '../../../../config/domain/models/config_keys.dart';
//
//
// class TWidget extends StatelessWidget {
//   //
//   const TWidget({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     //
//     AppLocalizations traductions = AppLocalizations.of(context)!;
//     //
//     ConfigBloc configBloc = context.read<ConfigBloc>();
//
//     // Compte numéro
//     Alias alias = (context.read<AliasBloc>().state as AliasExistState).alias;
//
//     // Compte solde bloc
//     CompteSoldeBloc compteSoldeBloc = CompteSoldeBloc(
//       Di.getCompteInputPort(),
//       configBloc,
//     )..add(GetSoldeCompteEvent(alias.compte));
//
//     return BlocProvider<CompteSoldeBloc>(
//       create: (_) => compteSoldeBloc,
//       child: BlocBuilder<ConfigBloc, ConfigState>(
//         bloc: configBloc,
//         buildWhen: (previousState, currentState) {
//           return currentState is ConfigLoadedState;
//         },
//         builder: (context, configState) {
//           // Paramètre d'affichage de l'oeil
//           String? hideEyeParam =
//               configState.configParams.params[ConfigKey.hideEye.code];
//           bool displayEye = hideEyeParam == "1" ? false : true;
//
//           //
//           return BlocBuilder<CompteSoldeBloc, CompteSoldeState>(
//             bloc: context.read<CompteSoldeBloc>(),
//             builder: (context, state) {
//               //
//               return InkWell(
//                 child: Column(
//                 //  mainAxisAlignment: MainAxisAlignment.start,
//                   //crossAxisAlignment: CrossAxisAlignment.end,
//                   children: [
//
//                     const SizedBox(height: 4),
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.start,
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   //  mainAxisAlignment: MainAxisAlignment.center,
//
//                   children: [
//                     Visibility(
//                       visible: true,
//                       child: Padding(
//                           padding: const EdgeInsets.only(left: 20),
//                           child: //ImageIcon(
//                           //  AssetImage(Images.homeFooterTransfer),
//                             Image.asset(Images.economieImage, width: 120, height: 120),
//                           //  size: 30,
//                           //  color: Colors.white,
//                         //  )
//                       ),
//                     ),
//                        //Image.asset(Images.economieImage, width: 120, height: 120)
//                     ]),
//
//                     const SizedBox(height: 4),
//
//
//                 Row(
//                    mainAxisAlignment: MainAxisAlignment.start,
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   children: [
//                     // Montant
//
//                     //const AssetImage(Images.homeFooterTransfer),
//
//                     Text(
//                       traductions.economieDescription,
//                      // style: Theme.of(context).textTheme.bodyLarge
//                       style: const TextStyle(fontWeight: FontWeight.bold),
//                     ),
//
//                   ],
//                 ),
//
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       crossAxisAlignment: CrossAxisAlignment.center,
//
//                       children: [
//                         // Montant
//
//                         //const AssetImage(Images.homeFooterTransfer),
//
//                         //
//
//                       Container(
//                       alignment: Alignment.center,
//                       width: MediaQuery.of(context).size.width / 1.7,
//                       decoration: ShapeDecoration(
//                         shape: RoundedRectangleBorder(
//                             borderRadius: BorderRadius.circular(30.0)),
//                         color: Colors.red
//                         ,
//                       ),
//                       child: const Row(
//                         mainAxisSize: MainAxisSize.min,
//                         children: <Widget>[
//                           Text("vdsv",
//                               style: TextStyle(
//                                   color: Colors.white,
//                                   fontSize: 18,
//                                   fontWeight: FontWeight.w500)),
//                           Visibility(
//                             visible: true,
//                             child: Padding(
//                                 padding: EdgeInsets.only(right: 30),
//                                 child: ImageIcon(
//                                   AssetImage(Images.homeFooterTransfer),
//                                   size: 30,
//                                   color: Colors.white,
//                                 )),
//                           ),
//
//                         //
//
//                       ],
//                     ),)],
//                     )],)
//
//               );
//             },
//           );
//         },
//       ),
//     );
//   }
// }
