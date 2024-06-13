import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/router.dart';
import '../../../../shared/widgets/loading_page.dart';
import '../../../security/domain/models/connected_user.dart';
import '../../../security/presentation/bloc/login/login_bloc.dart';
import '../bloc/alias_bloc.dart';
import '../bloc/alias_event.dart';
import '../bloc/alias_state.dart';
import 'alias_page_create_mbno_form.dart';
import 'alias_page_create_mbno_otp.dart';
import 'alias_page_create_options.dart';
import 'alias_page_error.dart';
import 'alias_page_success.dart';

class AliasPage extends StatelessWidget {
  //
  const AliasPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    AliasBloc aliasBloc = context.read<AliasBloc>();
    // Récupération des infors de l'utilisateur
    // NOus considérons que l'utiliosateur n'a qu'un seul compte principal
    // dont la référence est enregistrée dans les données utilisateur
    final loginBloc = context.read<LoginBloc>();
    ConnectedUser user = loginBloc.getConnectedUser()!;
    String compte = user.reference();
    // Commencer la construction de la page
    return BlocConsumer<AliasBloc, AliasState>(listenWhen: (context, state) {
      return state is AliasExistState || state is AliasCreationErrorState;
      //state is AliasMBNOCreationState;
    }, listener: (context, aliasState) {
      if (aliasState is AliasExistState) {
        // Show success popup

        // Afficher un message d'erreur: votre compte a déjà un alias de compte
        // Si vous voulez le changer, vous devez dabord supprimé l'alias actuel
        showModalBottomSheet<void>(
          context: context,
          builder: (BuildContext context) {
            return const AliasPageSuccess();
          },
          backgroundColor: Colors.transparent,
          isScrollControlled: true,
        ).then((value) => AppRouter.go(context, AppRouter.home));
      }
      // Erreur
      else if (aliasState is AliasCreationErrorState) {
        // Show error popup
        showModalBottomSheet<void>(
          context: context,
          builder: (BuildContext context) {
            return AliasPageError(error: aliasState.error!, compte: compte);
          },
          backgroundColor: Colors.transparent,
          isScrollControlled: true,
        );
      }
    }, buildWhen: (context, state) {
      return state is AliasInitialState ||
          state is AliasNotExistState ||
          state is AliasExistState ||
          state is AliasCreatingState ||
          state is AliasMBNOCreationState ||
          state is AliasMBNOVerificationState ||
          state is AliasCreationErrorState;
    }, builder: (context, aliasState) {
      return Scaffold(
        // Pour avoir le bouton de retour
        appBar: AppBar(
          leading: BackButton(
            onPressed: () {
              if (aliasState is AliasMBNOCreationState) {
                aliasBloc.add(FetchAliasEvent(compte));
              } //
              else if (aliasState is AliasMBNOVerificationState) {
                aliasBloc.add(CreateAliasMBNOEvent(compte));
              } //
              else {
                AppRouter.pushReplacement(context, AppRouter.introduction);
              }
            },
          ),
        ),
        // Contenu de la page de connexion
        body: SafeArea(
          child: _getPage(context, aliasState),
        ),
      );
    });
  }

  /// Determine la page à afficher en fonction de l'état
  Widget _getPage(
    BuildContext context,
    AliasState aliasState,
  ) {
    if (aliasState is AliasNotExistState ||
        aliasState is AliasCreationErrorState) {
      return const AliasPageCreateOptions();
    } //
    else if (aliasState is AliasMBNOCreationState) {
      return AliasPageCreateMBNOForm(aliasState: aliasState);
    } //
    else if (aliasState is AliasMBNOVerificationState) {
      return AliasPageCreateMBNOOtp(aliasState: aliasState);
    } //
    else {
      return LoadingPage(
        bgColor: Theme.of(context).colorScheme.background,
      );
    } //
  }
}
