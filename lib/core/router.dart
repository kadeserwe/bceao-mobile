import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:logger/logger.dart';
import 'package:pi_mobile_app/modules/economie/tirelire/presentation/pages/tirelire_widget.dart';
import 'package:pi_mobile_app/modules/economie/tireliregroupe/presentaion/pages/detailTransactions.dart';
import '../modules/economie/presentation/pages/formEconomie.dart';
import '../modules/alias/presentation/bloc/alias_bloc.dart';
import '../modules/alias/presentation/bloc/alias_event.dart';
import '../modules/alias/presentation/bloc/alias_state.dart';
import '../modules/alias/presentation/pages/alias_page.dart';
import '../modules/alias/presentation/pages/alias_pnt.dart';
import '../modules/economie/tirelire/presentation/pages/formAddArgent.dart';
import '../modules/economie/tirelire/presentation/pages/formCreerVirementRecurrent.dart';
import '../modules/economie/tirelire/presentation/pages/tirelireDetailArgent.dart';
import '../modules/economie/tirelire/presentation/pages/accueilTirelire.dart';
import '../modules/economie/tireliregroupe/presentaion/pages/CreerMembreTirelireGroupe.dart';
import '../modules/economie/tireliregroupe/presentaion/pages/parametres.dart';
import '../modules/economie/tireliregroupe/presentaion/pages/tirelireGroupe.dart';
import '../modules/home/presentation/pages/home_page.dart';
import '../modules/introduction/adapters/presentation/pages/introduction.dart';
import '../modules/profile/presentation/pages/compte/profile_compte_client_page.dart';
import '../modules/profile/presentation/pages/compte/profile_compte_details_page.dart';
import '../modules/profile/presentation/pages/compte/profile_compte_page.dart';
import '../modules/profile/presentation/pages/profile_page.dart';
import '../modules/profile/presentation/pages/securite/profile_securite_page.dart';
import '../modules/qrcode/domain/models/qrcode_data.dart';
import '../modules/qrcode/presentation/pages/qrcode_alias_page.dart';
import '../modules/qrcode/presentation/pages/qrcode_scan_page.dart';
import '../modules/security/domain/models/connected_user.dart';
import '../modules/security/presentation/bloc/login/login_bloc.dart';
import '../modules/security/presentation/pages/cgu/cgu.dart';
import '../modules/security/presentation/pages/change_password/change_password_page.dart';
import '../modules/security/presentation/pages/identification/identification_page.dart';
import '../modules/security/presentation/pages/login/login_page.dart';
import '../modules/security/presentation/pages/permissions/permissions_page.dart';
import '../modules/security/presentation/pages/poc/poc.dart';
import '../modules/transactions/domain/models/transaction.dart';
import '../modules/transactions/domain/models/transaction_send_command.dart';
import '../modules/transactions/domain/models/transaction_send_command_alias.dart';
import '../modules/transactions/domain/models/transaction_send_command_amount.dart';
import '../modules/transactions/domain/models/transaction_send_method.dart';
import '../modules/transactions/presentation/bloc/transaction_send/transaction_send_bloc.dart';
import '../modules/transactions/presentation/pages/transaction_details/transaction_details_page.dart';
import '../modules/transactions/presentation/pages/transaction_form/transaction_form_page.dart';
import '../modules/transactions/presentation/pages/transaction_form/transaction_form_page_qrcode.dart';
import '../modules/transactions/presentation/pages/transaction_form/transaction_form_page_verification.dart';
import '../modules/transactions/presentation/pages/transaction_search/transaction_search_page.dart';
import '../modules/transactions/presentation/pages/transaction_send/transaction_send_page.dart';

/// Définit la logique de routage / navigation entre les différentes pages de l'application
class AppRouter {
  //
  static final logger = Logger();

  /// Liste des routes de l'application
  static const introduction = "/introduction";

  static const login = "/login";
  static const loginCgu = "/login/cgu";
  static const loginPoc = "/login/poc";
  static const loginChangePassword = "/login/change-password";

  static const identificationInitial = "/identification/initial";
  static const identificationCheck = "/identification/check";

  // Alias
  static const alias = "/alias";
  static const aliasPnt = "/alias/pnt";
  static const aliasMBNOcreate = "/alias/mbno";
  static const aliasMBNOconfirm = "/alias/mbno/confirm";
  static const aliasClaim = "/alias-claim";

  // Permissions
  static const permissions = "/permissions";

  // Home
  static const home = "/home";

  // Transactions
  static const transactionSend = "/transaction/send_now";
  static const transactionSendDetails = "/transaction/send_now/details";
  static const transactionReceive = "/transaction/receive_now";
  static const transactionReceiveDetails = "/transaction/receive_now/:id";
  static const transactionFormPage = "/transaction-form-fields";
  static const transactionFormVerification = "/transaction-form-verification";
  static const transactionSearch = "/transaction-search";
  ///Economie
  static const economieNew = "/economie/economie_new";
  static const tirelire = "/economie/tirelire";
  static const tirelireAddargent = "/economie/tirelireaddargent";
  static const tirelireDetailargent = "/economie/tireliredetailargent";
  static const creerVirement = "/economie/creerVirement";
  static const tirelireGroupe = "/economie/tireliregroupe";
  static const creerMembreTirelireGroupe = "/economie/creerMembreTirelireGroupe";
  static const detailTresactions = "/economie/detailTresactions";
  static const parametres = "/economie/parametres";


  // QR Code
  static const qrcodeScan = "/qrcode/scan";
  static const qrcodeShow = "/qrcode/show";
  static const qrcodeTransactionSend = "/qrcode/send";
  static const qrcodeTransactionReceive = "/qrcode/scan/receive";

  /// Profile
  static const profile = "/profile";
  static const profileCompte = "/profile/compte";
  static const profileComptePersonnel = "/profile/compte/personnel";
  static const profileCompteDetails = "/profile/compte/details";
  static const profileSecurite = "/profile/securite";
  static const profileParametre = "/profile/parametre";
  static const profileParametreTheme = "/profile/parametre/theme";

  static const inviteFriends = "/invitations";

  /// private constructor which prevents the class from being instantiated.
  AppRouter._();

  /// Méthode qui retourne la configuration des routes
  static GoRouter routes(String initial) {
    //
    logger.i('Route initiale $initial');
    return GoRouter(
      initialLocation: initial,
      routes: [
        // Page onboarding / introduction (videos)
        GoRoute(
          path: introduction,
          builder: (context, state) => const IntroductionPage(),
        ),
        // Page de connexion
        GoRoute(
          path: login,
          builder: (context, state) => const LoginPage(),
          routes: [
            // Pages enfants dans login
            GoRoute(
              path: 'cgu', // NOTE: Pas besoin de mettre "/"
              pageBuilder: (context, state) => DialogPage(
                builder: (_) => const CguPage(),
              ),
            ),
            GoRoute(
              path: 'poc', // accessible via /login/poc
              pageBuilder: (context, state) => DialogPage(
                builder: (_) => const PocPage(),
              ),
            ),
            // Changer mot de passe
            GoRoute(
              path:
                  'change-password/:username', // accessible via /login/change-password
              builder: (context, state) {
                final username = state.pathParameters['username'];
                return ChangePasswordPage(username: username!);
              },
            ),
          ],
        ),
        // Identification
        GoRoute(
          path: identificationInitial,
          builder: (context, state) {
            return const IdentificationPage(action: 'initial');
          },
        ),
        GoRoute(
          path: identificationCheck,
          builder: (context, state) {
            return const IdentificationPage(action: 'check');
          },
        ),
        // Permissions
        GoRoute(
          path: permissions,
          builder: (context, state) => const PermissionsPage(),
        ),
        // Page alias
        GoRoute(
          path: alias,
          builder: (context, state) => const AliasPage(),
          routes: [
            GoRoute(
              path: 'pnt', // NOTE: Pas besoin de mettre "/"
              pageBuilder: (context, state) => DialogPage(
                builder: (_) => const AliasPntPage(),
              ),
            ),
          ],
        ),
        // Page d'accueil
        GoRoute(
          path: home,
          builder: (context, state) {
            return const HomePage();
          },
          redirect: (context, state) async {
            // Vérifier si le problème a un alias ou pas avant
            AliasBloc aliasBloc = context.read<AliasBloc>();
            AliasState aliasState;
            if (aliasBloc.state is AliasExistState) {
              aliasState = aliasBloc.state;
            } else {
              //
              final loginBloc = context.read<LoginBloc>();
              ConnectedUser user = loginBloc.getConnectedUser()!;
              //
              aliasBloc.add(FetchAliasEvent(user.reference()));
              //
              final completer = Completer<AliasState>();
              final listener = aliasBloc.stream.listen((aliasState) {
                completer.complete(aliasState);
              });
              aliasState = await completer.future;
              await listener.cancel(); // Cancel the listener
            }

            if (aliasState is! AliasExistState) {
              return alias;
            } else {
              return null;
            }
          },
        ),

        // Transaction - Send
        GoRoute(
          path: transactionSend,
          pageBuilder: (context, state) {
            return DialogPage(
              builder: (context) => const TransactionSendPage(
                action: "send_now",
              ),
            );
          },
        ),
        // Transaction - Receive
        GoRoute(
          path: transactionReceive,
          pageBuilder: (context, state) {
            return DialogPage(
              builder: (context) => const TransactionSendPage(
                action: "receive_now",
              ),
            );
          },
        ),


        // Transaction - form
        GoRoute(
          path: transactionFormPage,
          builder: (context, state) {
            return BlocProvider<TransactionSendBloc>.value(
              value: state.extra! as TransactionSendBloc,
              child: const TransactionFormPage(),
            );
          },
        ),
        // Transaction - verification
        GoRoute(
          path: transactionFormVerification,
          builder: (context, state) {
            return BlocProvider<TransactionSendBloc>.value(
              value: state.extra! as TransactionSendBloc,
              child: const TransactionVerificationPage(),
            );
          },
        ),
        // Transaction - Transferts - details
        GoRoute(
          path: transactionSendDetails,
          pageBuilder: (context, state) {
            final Transaction tx = state.extra! as Transaction;
            return DialogPage(
                builder: (_) => TransactionDetailsPage(transaction: tx));
          },
        ),
        // Transaction -transferts -list
        GoRoute(
          path: transactionSearch,
          builder: (context, state) => const TransactionSearchPage(),
        ),
        // Scan QR Code
        GoRoute(
          path: qrcodeScan,
          builder: (context, state) => const QrcodeScanPage(),
        ),
        // Show my qr code
        GoRoute(
          path: qrcodeShow,
          builder: (context, state) => const QrCodeAliasPage(),
        ),
        GoRoute(
            path: qrcodeTransactionSend,
            builder: (context, state) {
              // Compte du client payeur
              final aliasBloc = context.read<AliasBloc>();
              final AliasExistState aliasState =
                  aliasBloc.state as AliasExistState;
              // Page de transfert par qrcode
              final QrcodeData qrcodeData = state.extra! as QrcodeData;
              return TransactionFormPageQrcode(
                command: TransactionSendCommand(
                  compte: aliasState.alias.compte,
                  action: TransactionSendCommand.actionSendNow,
                  method: TransactionSendMethod.qrcode,
                  alias: TransactionSendCommandAlias(value: qrcodeData.alias),
                  canal: qrcodeData.channel,
                  amount: qrcodeData.montant != null
                      ? TransactionSendCommandAmount(value: qrcodeData.montant!)
                      : null,
                  txId: qrcodeData.txId,
                ),
              );
            }),
        // Show My QR Code

        // Profile / Paramètres
        GoRoute(
          path: profile,
          builder: (context, state) => const ProfilePage(),
          routes: [
            // Sécurite et confidentialité
            GoRoute(
              path: 'securite',
              builder: (context, state) => const ProfileSecuritePage(),
            ),
            GoRoute(
              path: 'compte',
              builder: (context, state) => const ProfileComptePage(),
              routes: [
                GoRoute(
                  path: 'personnel',
                  builder: (context, state) => const ProfileCompteClientPage(),
                ),
                GoRoute(
                  path: 'details',
                  builder: (context, state) => const ProfileCompteDetailsPage(),
                ),
              ],
            ),
          ],
        ),
        // new economie
        GoRoute(
          path: economieNew,
          pageBuilder: (context, state) {
            return DialogPage(
              builder: (context) => const Formeconomie(
                // aliasState: 'null',
              ),


            );
          },
        ),

        /// Naviguer vers accueil tirelire
        GoRoute(
          path: tirelire,
          pageBuilder: (context, state) {
            return DialogPage(
              builder: (context) => const AccueilTirelire (
                // aliasState: 'null',
              )//EconomieWidget


            );
          },
        ),

        /// Naviguer vers accueil tirelire de Groupe
        GoRoute(
          path: tirelireGroupe,
          pageBuilder: (context, state) {
            return DialogPage(
                builder: (context) => const TirelireGroupe (
                  // aliasState: 'null',
                )//EconomieWidget


            );
          },
        ),
        /// Naviguer vers membre du Groupe
        GoRoute(
          path: creerMembreTirelireGroupe,
          pageBuilder: (context, state) {
            return DialogPage(
                builder: (context) => const CreerMembreTirelireGroupe  (
                  // aliasState: 'null',
                )//EconomieWidget


            );
          },
        ),

        /// Naviguer vers detail transaction d'un membre
        GoRoute(
          path: detailTresactions,
          pageBuilder: (context, state) {
            return DialogPage(
                builder: (context) => const DetailTransactions  (
                  // aliasState: 'null',
                )//EconomieWidget


            );
          },
        ),

        /// Naviguer vers parametres
        GoRoute(
          path: parametres,
          pageBuilder: (context, state) {
            return DialogPage(
                builder: (context) => const Parametres  (
                  // aliasState: 'null',
                )//EconomieWidget


            );
          },
        ),
        // tirelireAdd Argent
        GoRoute(
          path: tirelireAddargent,
          pageBuilder: (context, state) {
            return DialogPage(
                builder: (context) => const FormAddArgent (
                  // aliasState: 'null',
                )//EconomieWidget


            );
          },
        ),
        /// Naviguer pour creer un virement recurrent
        GoRoute(
          path: creerVirement,
          pageBuilder: (context, state) {
            return DialogPage(
                builder: (context) => const FormCreerVirementRecurrent (
                  // aliasState: 'null',
                )//EconomieWidget


            );
          },
        ),
/// Naviguer vers Tirelire detail Argent
        GoRoute(
          path: tirelireDetailargent,
          pageBuilder: (context, state) {
            return DialogPage(
                builder: (context) => const TirelireDetailArgent (
                  // aliasState: 'null',
                )//EconomieWidget


            );
          },
        ),
      ],
      // The errorPageBuilder is used to display a custom error page
      // if the user navigates to a page that does not exist
      errorPageBuilder: (context, state) => const MaterialPage(
        child: NotFoundPage(),
      ),
    );
  }

  /// Permet de naviguer entre les pages
  static void go(
    BuildContext context,
    String route,
  ) async {
    await context.push(route);
  }

  /// Permet de naviguer entre les pages
  static void push(
    BuildContext context,
    String route, {
    Object? params,
  }) async {
    await context.push(route, extra: params);
  }

  /// Permet de naviguer entre les pages
  static void pushReplacement(
    BuildContext context,
    String route, {
    Object? params,
  }) async {
    context.pushReplacement(route, extra: params);
  }

  /// Fermer un dialogue
  static void pop(BuildContext context, {Object? value}) {
    context.pop(value);
  }
}

/// Page affichée si aucune page trouvée
class NotFoundPage extends StatelessWidget {
  //
  const NotFoundPage({super.key});

  ///
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Pour avoir le bouton de retour
      appBar: AppBar(),
      body: const Center(child: Text("A venir")),
    );
  }
}

/// Page contenant pour afficher des dialogues
/// En utilisant le systeme de routage go-router
class DialogPage<T> extends Page<T> {
  //
  /// Permet de savoir si le dialog doit être fermé
  /// lorsqu'on clique sur la barrière
  final bool barrierDismissible;

  /// Ce padding permet de gérer la marge entre le contenu du dialog
  /// et cotés(bas/haut/gauche/droite) du devise
  final EdgeInsets insetPadding;

  /// Avec se shape nous pouvons agir sur le style de la bordure
  final ShapeBorder shape;

  /// Positionner du dialog
  final AlignmentGeometry alignment;

  /// Contenu du dialog
  /// Ce contenu ne doit pas etre dans un Scafold(body),
  /// vous pouvez directement dans page retourner le widget à afficher.
  final WidgetBuilder builder;

  /// Constructeur
  const DialogPage({
    required this.builder,
    this.barrierDismissible = true,
    this.insetPadding = const EdgeInsets.fromLTRB(0.0, 20.0, 0.0, 00.0),
    this.shape = const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topRight: Radius.circular(15.0),
        topLeft: Radius.circular(15.0),
      ),
    ),
    this.alignment = Alignment.bottomCenter,
    super.key,
    super.name,
    super.arguments,
    super.restorationId,
  });

  @override
  Route<T> createRoute(BuildContext context) {
    //
    return DialogRoute<T>(
      context: context,
      settings: this,
      builder: (context) => Dialog(
        // Dialog padding
        insetPadding: insetPadding,
        //
        alignment: alignment,
        //
        shape: shape,
        //
        child: builder(context),
      ),
      barrierDismissible: barrierDismissible,
    );
  }
}
