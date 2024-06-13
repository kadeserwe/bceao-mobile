import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:pi_mobile_app/shared/widgets/loading_page.dart';

import '../../../../../core/di.dart';
import '../../../../../core/router.dart';
import '../../../../../shared/widgets/my_page_container.dart';
import '../../../../config/adapters/ui/bloc/config_bloc.dart';
import '../../../../config/adapters/ui/bloc/config_state.dart';
import '../../../../config/domain/models/config_keys.dart';
import '../../../domain/models/permission_type.dart';
import '../../bloc/permissions/permissions_bloc.dart';
import '../../bloc/permissions/permissions_event.dart';
import '../../bloc/permissions/permissions_state.dart';
import 'permissions_contact.dart';
import 'permissions_notification.dart';

/// Pour afficher les vues d'explications des permissions demandées dans l'APP
/// - notifications
/// - contacts
/// Pour la géolocalisation, une vue d'explication n'est pas donnée
/// La permission de géolocalisation sera demandée
/// la première fois que l'utilisateur fera un transfert
class PermissionsPage extends StatelessWidget {
  //
  const PermissionsPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    //
    // Récupération du bloc de configuration
    ConfigBloc configBloc = context.read<ConfigBloc>();
    // La config étant déjà chargée au démarrage de l'app
    ConfigLoadedState configState = configBloc.state as ConfigLoadedState;
    Map<String, String?> configParams = configState.configParams.params;

    // Création du bloc pour les permissions
    PermissionType permissionToAsk =
        configParams[ConfigKey.permissionNotification.code] == null
            ? PermissionType.notification
            : PermissionType.contact;
    PermissionBloc permissionBloc = PermissionBloc(
      Di.getPermissionInputPort(),
      configBloc,
      permissionToAsk,
    );

    return SafeArea(
      child: Scaffold(
        // Pour avoir le bouton de retour
        appBar: AppBar(
          leading: GestureDetector(
            onTap: () {
              permissionBloc.add(const FinishPermissionEvent());
            },
            child: const Icon(Icons.close),
          ),
        ),
        // Contenu de la page de connexion
        body: MyPageContainer(
          child: BlocProvider(
            create: (context) => permissionBloc,
            child: BlocConsumer<PermissionBloc, PermissionState>(
              listenWhen: (context, state) {
                return state is PermissionFinalState;
              },
              listener: (context, state) {
                if (state is PermissionFinalState) {
                  AppRouter.pushReplacement(context, AppRouter.home);
                }
              },
              // buildWhen: (context, state) {
              //   return state is PermissionInitialState;
              // },
              builder: (context, permissionState) {
                // Demande de configuration
                if (permissionState is PermissionInitialState &&
                    permissionState.permission ==
                        PermissionType.notification) //
                {
                  return const PermissionsNotification();
                } else if (permissionState is PermissionInitialState &&
                    permissionState.permission == PermissionType.contact) {
                  return const PermissionsContact();
                }
                //
                else {
                  return const LoadingPage();
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}
