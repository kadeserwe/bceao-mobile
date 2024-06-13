import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../shared/widgets/my_page_container.dart';
import '../../domain/models/alias_mbno_otp_command.dart';
import '../bloc/alias_bloc.dart';
import '../bloc/alias_event.dart';
import '../bloc/alias_state.dart';
import 'alias_page_create_mbno_timer.dart';

class AliasPageCreateMBNOOtp extends StatelessWidget {
  //
  const AliasPageCreateMBNOOtp({
    super.key,
    required this.aliasState,
  });
  final AliasMBNOVerificationState aliasState;

  // Nombre de chiffres du code PIN
  final int pinLength = AliasMbnoOtpCommand.otpSize;

  @override
  Widget build(BuildContext context) {
    //
    AppLocalizations localisation = AppLocalizations.of(context)!;
    // Form width
    double paddingX = 20;
    double formWidth = MediaQuery.of(context).size.width - (paddingX * 2);
    double fieldWidth = (formWidth / pinLength) - 8;
    // Gestion du focus des champs
    List<FocusNode> fieldFocusList =
        List.generate(pinLength, (index) => FocusNode());
    // Controller
    List<TextEditingController> fieldControllerList =
        List.generate(pinLength, (index) => TextEditingController());
    // valeur de l'alias numéro de téléphone
    AliasBloc aliasBloc = context.read<AliasBloc>();

    List<FocusNode> nodes = [];
    List<TextEditingController> controllers = [];
    for (var i = 0; i < pinLength; i++) {
      nodes.add(FocusNode());
      controllers.add(TextEditingController());
    }

    String phoneNumber = aliasState.values.phoneNumber!.value()!;

    return MyPageContainer(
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
                  // Titre de la page
                  Text(
                    localisation.verifyPhoneNumberPageTitle,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                  //
                  const SizedBox(height: 5.0),

                  // Sous titre de la page
                  Text(
                    localisation.verifyPhoneNumberPageSubTitle(phoneNumber),
                    style: Theme.of(context).textTheme.displaySmall,
                  ),

                  //
                  const SizedBox(height: 32),

                  // Code Pin input
                  Form(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      mainAxisSize: MainAxisSize.max,
                      children: drawPinInputFields(
                        context,
                        fieldWidth,
                        fieldFocusList,
                        fieldControllerList,
                        aliasBloc,
                        aliasState,
                      ),
                    ),
                  ),
                  // Séparateur
                  const SizedBox(height: 24),

                  //
                  /// Message d'erreur du code otp
                  if (aliasState.error != null)
                    Padding(
                      padding: const EdgeInsets.only(
                        left: 8.0,
                        top: 2.0,
                        bottom: 5.0,
                      ),
                      child: Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          '\u26a0 ${localisation.aliaMBNOInvalidOtpMessage}',
                          style:
                              Theme.of(context).inputDecorationTheme.errorStyle,
                        ),
                      ),
                    ),

                  // Renvoyer le code
                  // if (aliasState is! AliasExistState)
                  if (aliasBloc.state is AliasMBNOVerificationState)
                    const Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        AliasMBNOCountdownTimer(),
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

  List<TextFormField> drawPinInputFields(
    BuildContext context,
    double fieldWidth,
    List<FocusNode> fieldFocusList,
    List<TextEditingController> fieldControllerList,
    AliasBloc aliasBloc,
    AliasState aliasState,
  ) {
    List<TextFormField> fields = [];
    List<int> pin = []; //aliasState.otpCode;
    for (var i = 0; i < pinLength; i++) {
      bool hasFocus = i == pin.length;
      debugPrint("has focus $hasFocus");
      // Ajoute les champs du formulaire
      fields.add(TextFormField(
        // Default => show number pad
        keyboardType: TextInputType.number,
        // Accepts digits only
        inputFormatters: [FilteringTextInputFormatter.digitsOnly],
        // Style du texte
        style: Theme.of(context).textTheme.headlineMedium,
        //
        textAlign: TextAlign.center,
        // Autofocus
        autofocus: i == pin.length,
        focusNode: fieldFocusList[i],
        controller: fieldControllerList[i],
        // Taille du champ
        decoration: InputDecoration(
          labelText: "",
          constraints: BoxConstraints(
            minWidth: fieldWidth,
            maxWidth: fieldWidth,
            minHeight: 56,
            maxHeight: 56,
          ),
          labelStyle: Theme.of(context).inputDecorationTheme.labelStyle,
          hintStyle: Theme.of(context).inputDecorationTheme.hintStyle,
        ),
        onChanged: (text) {
          //
          if (text.isNotEmpty) {
            if (i < pinLength - 1) {
              fieldFocusList[i].unfocus();
              FocusScope.of(context).requestFocus(fieldFocusList[i + 1]);
              fieldControllerList[i + 1].text = " ";
            }
          } //
          else if (i > 0 && text.isEmpty) {
            fieldFocusList[i].unfocus();
            FocusScope.of(context).requestFocus(fieldFocusList[i - 1]);
            fieldControllerList[i - 1].text = " ";
          }
          if (aliasState is AliasMBNOVerificationState) {
            verifyOTPCode(fieldControllerList, aliasBloc, aliasState, text, i);
          }
        },
      ));
    }
    return fields;
  }

  void verifyOTPCode(
    List<TextEditingController> fieldControllerList,
    AliasBloc aliasBloc,
    AliasMBNOVerificationState aliasState,
    String text,
    int i,
  ) {
    List<int> pin = [];
    for (var i = 0; i < pinLength; i++) {
      if (fieldControllerList[i].text.trim().isNotEmpty) {
        pin.add(int.parse(fieldControllerList[i].text));
      }
    }
    if (pin.length == pinLength) {
      aliasBloc.add(CheckPhoneNumberVerificationEvent(
        aliasState.values,
        int.parse(text),
        i,
        AliasMbnoOtpCommand(pin),
      ));
    }
  }
}
