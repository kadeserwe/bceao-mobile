import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import '../modules/alias/presentation/bloc/alias_bloc.dart';
import '../modules/config/adapters/ui/bloc/config_bloc.dart';
import '../modules/config/adapters/ui/bloc/config_state.dart';
import '../modules/config/domain/models/config_keys.dart';
import '../modules/contacts/presentation/bloc/contact_bloc.dart';
import '../modules/profile/presentation/bloc/hide_amount/hide_amount_bloc.dart';
import '../modules/security/presentation/bloc/identification/identification_bloc.dart';
import '../modules/security/presentation/bloc/login/login_bloc.dart';
import 'di.dart';
import 'router.dart';
import 'theme.dart';

/// Premier widget Application lancée par le main
class App extends StatelessWidget {
  //
  /// Constructeur de l'app
  const App({Key? key}) : super(key: key);

  ///
  @override
  Widget build(BuildContext context) {
    // Alors afficher maintenant l'application
    // En considérant les données de configuration
    ConfigBloc configBloc = ConfigBloc(Di.getConfigInputPort());
    return MultiBlocProvider(
      providers: [
        BlocProvider<ConfigBloc>(
          create: (BuildContext context) => configBloc,
        ),
        BlocProvider<LoginBloc>(
          create: (BuildContext context) => LoginBloc(
            Di.getConnexionInputPort(),
          ),
        ),
        BlocProvider<IdentificationBloc>(
          create: (BuildContext context) => IdentificationBloc(
            Di.getIdentificationInputPort(),
          ),
        ),
        BlocProvider<AliasBloc>(
          create: (BuildContext context) => AliasBloc(
            Di.getAliasInputPort(),
          ),
        ),

        // For use of contacts list
        BlocProvider(
          create: (BuildContext context) => ContactBloc(),
        ),

        // Listener to phone movement to hide / show amount
        BlocProvider(
          create: (BuildContext context) => ParametreHideAmountBloc(
            configBloc,
          ),
        ),
      ],
      child: _appLayout(configBloc.state as ConfigLoadedState),
    );
  }

  /// Affiche l'application selon le theme de l'utilisateur
  /// Détermine la page initiale de l'application
  /// Affiche la première page à afficher
  MaterialApp _appLayout(ConfigLoadedState configState) {
    // Récuperer les paramètres de démarrage
    Map<String, String?> params = configState.configParams.params;

    // Déterminer le theme à utiliser
    ThemeData theme = params[ConfigKey.preferedTheme.code] != null
        ? Themer.get(params[ConfigKey.preferedTheme.code]!)
        : Themer.get(Themes.light.code);

    // Afficher la page principale
    String pageInitiale = params[ConfigKey.introductionPassed.code] == null
        ? AppRouter.introduction
        : AppRouter.login;

    // Passer également la configuration pour le routage dans l'Application
    return MaterialApp.router(
      theme: theme,
      routerConfig: AppRouter.routes(pageInitiale),
      debugShowCheckedModeBanner: false,
      localizationsDelegates: const [
        // provides localized strings and other values
        // for the Material Components library.
        GlobalMaterialLocalizations.delegate,
        // defines the default text direction,
        // either left-to-right or right-to-left, for the widgets library.
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        // Custom translation
        AppLocalizations.delegate,
      ],
      supportedLocales: const [
        Locale('fr'), // Français
        Locale('en'), // English
        Locale('pt'), // Portuguese
      ],
      // Recupération du locale de l'utilisateur
      localeResolutionCallback: (deviceLocale, supportedLocales) {
        for (var locale in supportedLocales) {
          if (locale.languageCode == deviceLocale!.languageCode) {
            return deviceLocale;
          }
        }
        return supportedLocales.first;
      },
      // Scollbehavior
      scrollBehavior: const MaterialScrollBehavior().copyWith(
        dragDevices: PointerDeviceKind.values.toSet(),
      ),
    );
  }
}
