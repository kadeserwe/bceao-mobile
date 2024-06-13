import 'package:flutter/material.dart';

import '../../../../core/router.dart';
import '../../../../shared/widgets/my_page_container.dart';

/// Page d'affichage de Pourquoi avons-nous besoin du numéro de téléphone?
class AliasPntPage extends StatelessWidget {
  //
  const AliasPntPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    //
    return MyPageContainer(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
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
          Expanded(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 0, 0),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Pourquoi avons-nous besoin du numéro de téléphone ?",
                      style: Theme.of(context).textTheme.titleSmall,
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    //
                    Text(
                      '''Les applications financières sont de plus en plus populaires, 
                      car de plus en plus de personnes utilisent leurs appareils électroniques 
                      pour effectuer des transactions. 
                      Si la commodité d'une application financière est évidente, 
                      certains utilisateurs peuvent se demander pourquoi 
                      l'application requiert l'accès à leur numéro de téléphone. Dans cet article, nous expliquerons les raisons pour lesquelles une application financière peut avoir besoin de votre numéro de téléphone.''',
                      style: Theme.of(context).textTheme.bodyLarge,
                    ),
                    const SizedBox(
                      height: 16,
                    ),

                    // Liste des politiques
                    for (var conditions in getConditions(context)) ...[
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "${conditions['title']}",
                            style: Theme.of(context).textTheme.headlineSmall,
                          ),
                          const SizedBox(
                            height: 12,
                          ),
                          Text(
                            "${conditions['message']}",
                            style: Theme.of(context).textTheme.bodyLarge,
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 12,
                      ),
                    ],

                    const SizedBox(
                      height: 20,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Map<String, dynamic>> getConditions(context) {
    return [
      {
        "title": "Vérification",
        "message": "Lorsque vous vous inscrivez à une application financière,"
            '''vous devez fournir votre numéro de téléphone. En effet, l’institution financière a besoin de vérifier que vous êtes une personne réelle et non un robot. L'application enverra un code de vérification à votre numéro de téléphone et vous devrez le saisir dans l'application pour confirmer votre identité. Cette étape permet de s'assurer que seuls les utilisateurs autorisés ont accès à l'application.''',
      },
      {
        "title": "Sécurité",
        "message":
            '''Les applications financières exigent un niveau de sécurité élevé pour protéger vos informations. L'un des moyens d'y parvenir est de lier votre numéro de téléphone à votre compte. Cela permet à votre institution financière de vous envoyer des alertes en cas d'activité suspecte sur votre compte. Par exemple, si quelqu'un tente de se connecter à votre compte à partir d'un appareil inconnu, l’institution peut vous envoyer un message pour vous en informer. Il s'agit d'une fonction essentielle qui peut contribuer à prévenir la fraude et à protéger votre argent.''',
      },
      {
        "title": "Authentification à double facteurs",
        "message":
            '''L'authentification à double facteurs est une fonction de sécurité qui exige que vous fournissiez deux formes d'identification pour accéder à votre compte. Votre numéro de téléphone peut être utilisé comme deuxième forme d'identification dans ce processus. Lorsque vous vous connectez à l'application de votre institution financière à partir d'un nouvel appareil, l'application peut envoyer un code de vérification à votre numéro de téléphone. Vous devrez saisir ce code dans l'application pour accéder à votre compte. Cette fonction ajoute un niveau de sécurité supplémentaire à votre application.''',
      },
      {
        "title": "Support client",
        "message":
            '''En conclusion, fournir votre numéro de téléphone à l'application de votre institution financière est nécessaire pour la vérification, la sécurité, l'authentification à double facteurs et l'assistance à la clientèle. En fournissant votre numéro de téléphone, vous pouvez vous assurer que votre compte est sécurisé et vous pouvez bénéficier d'un service client rapide et efficace lorsque vous en avez besoin.''',
      },
    ];
  }
}
