import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:logger/logger.dart';
import 'package:pi_mobile_app/modules/contacts/presentation/bloc/contact_event.dart';
import '../../../../../core/theme.dart';
import '../../../../contacts/presentation/bloc/contact_bloc.dart';

import '../../../../../core/assets.dart';

class TransactionSendPageInput extends StatelessWidget {
  ///
  const TransactionSendPageInput({super.key});
  static final logger = Logger();
  @override
  Widget build(BuildContext context) {
    AppLocalizations traductions = AppLocalizations.of(context)!;
    final contactBloc = context.read<ContactBloc>();
    return Card(
      child: SizedBox(
        height: 36,
        child: TextField(
          keyboardType: TextInputType.text,
          style: Theme.of(context).textTheme.displayLarge,
          decoration: InputDecoration(
            prefixIcon: const Icon(Icons.search, color: Themer.neural03Color),
            suffixIcon: IconButton(
              icon: const ImageIcon(
                AssetImage(Images.homeFooterQrcode),
                color: Themer.neural03Color,
                size: 18,
              ),
              onPressed: () {
                //
              },
            ),
            filled: true,
            border: InputBorder.none,
            hintText: traductions.transactionsSendInputHint,
            hintStyle: Theme.of(context)
                .textTheme
                .displayMedium! //
                .copyWith(color: Themer.neural03Color),
          ),
          onChanged: (value) {
            contactBloc.add(ContactSearchEvent(value));
          },
          onSubmitted: (value) {
            logger.i('search $value');
          },
        ),
      ),
    );
  }
}
