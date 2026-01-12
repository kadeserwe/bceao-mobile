import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../core/assets.dart';
import '../../../../core/di.dart';
import '../../../../shared/widgets/amount_widget.dart';
import '../../../../shared/widgets/skeleton_widget.dart';
import '../../../alias/domain/models/alias.dart';
import '../../../alias/presentation/bloc/alias_bloc.dart';
import '../../../alias/presentation/bloc/alias_state.dart';
import '../../../compte/presentation/bloc/solde/solde_bloc.dart';
import '../../../compte/presentation/bloc/solde/solde_event.dart';
import '../../../compte/presentation/bloc/solde/solde_state.dart';
import '../../../config/adapters/ui/bloc/config_bloc.dart';
import '../../../config/adapters/ui/bloc/config_event.dart';
import '../../../config/adapters/ui/bloc/config_state.dart';
import '../../../config/domain/models/config_keys.dart';


class EconomieWidget extends StatelessWidget {
  //
  const EconomieWidget({super.key});

  @override
  Widget build(BuildContext context) {
    //
    AppLocalizations traductions = AppLocalizations.of(context)!;
    //
    ConfigBloc configBloc = context.read<ConfigBloc>();

    // Compte numéro
    Alias alias = (context.read<AliasBloc>().state as AliasExistState).alias;

    // Compte solde bloc
    CompteSoldeBloc compteSoldeBloc = CompteSoldeBloc(
      Di.getCompteInputPort(),
      configBloc,
    )..add(GetSoldeCompteEvent(alias.compte));

    return BlocProvider<CompteSoldeBloc>(
      create: (_) => compteSoldeBloc,
      child: BlocBuilder<ConfigBloc, ConfigState>(
        bloc: configBloc,
        buildWhen: (previousState, currentState) {
          return currentState is ConfigLoadedState;
        },
        builder: (context, configState) {
          // Paramètre d'affichage de l'oeil
          String? hideEyeParam =
              configState.configParams.params[ConfigKey.hideEye.code];
          bool displayEye = hideEyeParam == "1" ? false : true;

          //
          return BlocBuilder<CompteSoldeBloc, CompteSoldeState>(
            bloc: context.read<CompteSoldeBloc>(),
            builder: (context, state) {
              //
              return InkWell(
                child: Column(
                //  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [

                    const SizedBox(height: 4),

                       Image.asset(Images.economieImage, width: 120, height: 120),

                    const SizedBox(height: 4),


                Row(
                   mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Montant

                    //const AssetImage(Images.homeFooterTransfer),

                    Text(
                      traductions.economieDescription,
                     // style: Theme.of(context).textTheme.bodyLarge
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),

                  ],
                ),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Montant

                        //const AssetImage(Images.homeFooterTransfer),

                        Text(
                            traductions.economieDescription1,
                           // style: Theme.of(context).textTheme.displayLarge
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),

                      ],
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
