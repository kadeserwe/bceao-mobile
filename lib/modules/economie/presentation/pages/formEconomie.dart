import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:pi_mobile_app/modules/economie/presentation/pages/test.dart';

import '../../../../../core/di.dart';
import '../../../../../core/router.dart';
import '../../../../../core/theme.dart';
import '../../../../../shared/widgets/my_page_container.dart';
import '../../../../core/assets.dart';
import '../../../../shared/models/uemoa_countries.dart';
import '../../../../shared/widgets/input_text.dart';
import '../../../../shared/widgets/menu_actions_widget_arrow.dart';
import '../../../../shared/widgets/my_page_container1.dart';
import '../../../alias/domain/models/alias.dart';
import '../../../alias/domain/models/alias_create_command.dart';
import '../../../alias/presentation/bloc/alias_bloc.dart';
import '../../../alias/presentation/bloc/alias_event.dart';
import '../../../alias/presentation/bloc/alias_state.dart';
import '../../../security/domain/models/connected_user.dart';
import '../../../security/presentation/bloc/login/login_bloc.dart';
import '../../../transactions/domain/models/transaction_send_command.dart';
import '../../../transactions/presentation/bloc/transaction_send/transaction_send_bloc.dart';
import '../../../transactions/presentation/bloc/transaction_send/transaction_send_event.dart';
import '../../../transactions/presentation/bloc/transaction_send/transaction_send_state.dart';
import '../../../transactions/presentation/pages/transaction_send/transaction_send_page_contacts.dart';
import '../../../transactions/presentation/pages/transaction_send/transaction_send_page_input.dart';
import '../../../transactions/presentation/pages/transaction_send/transaction_send_page_options.dart';
import '../../../transactions/presentation/pages/transaction_send/transaction_send_page_recents.dart';
import '../../tirelire/presentation/pages/tirelire_widget.dart';
class Formeconomie extends StatelessWidget {
  //
  const Formeconomie({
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
          // Le formulaire
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  // Titre de la page
                  Text(
                    traductions.economieTitlle,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  //
                  const SizedBox(height: 5.0),
                  // Sous titre de la page
                  Text(
                    traductions.economieSubtitle,
                    style: Theme.of(context).textTheme.displaySmall,
                  ),
                  //
                  const SizedBox(height: 32),

                  // Programmer  Tirelire
                  MenuActionsWidgetArrow(
                    items: [
                      // item de   Tirelire
                      MenuActionItemArrow(
                        Images.economiePerson,
                        traductions.economieTitlle1,
                        traductions.economieSubtitle1,
                        Images.arrowImage,

                            () => {
                          AppRouter.push(context, AppRouter.tirelire)
                        },
                        iconSize: 20,
                      ),
                    ],
                  ),
                  // Séparateur


                  // Programmer  Tirelire de Groupe
                  MenuActionsWidgetArrow(
                    items: [
                      // Programmer  Tirelire de Groupe
                      MenuActionItemArrow(
                        Images.economieUserGroup,
                        traductions.economieTitlle2,
                        traductions.economieSubtitle2,
                        Images.arrowImage,
                            () => {
                              AppRouter.push(context, AppRouter.tirelireGroupe)
                        },
                        iconSize: 20,
                      ),
                    ],
                  ),
                  MenuActionsWidgetArrow(
                    items: [
                      // Programmer  Tontine gérée
                      MenuActionItemArrow(
                        Images.economieUserGroup,
                        traductions.economieTitlle3,
                        traductions.economieSubtitle3,
                        Images.arrowImage,
                            () => {
                            AppRouter.push(context, AppRouter.tirelire),
                        },
                        iconSize: 20,
                      ),
                    ],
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


/// style: Theme.of(context)
//             .textTheme
//             .displaySmall!
//             .copyWith(color: Themer.neural04Color),