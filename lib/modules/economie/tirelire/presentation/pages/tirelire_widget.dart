import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:pi_mobile_app/core/theme.dart';
import '../../../../../core/assets.dart';
import '../../../../../core/di.dart';
import '../../../../../core/router.dart';
import '../../../../../shared/widgets/cta_n_widget.dart';
import '../../../../../shared/widgets/my_page_container.dart';
import '../../../../alias/domain/models/alias.dart';
import '../../../../alias/presentation/bloc/alias_bloc.dart';
import '../../../../alias/presentation/bloc/alias_state.dart';
import '../../../../compte/presentation/bloc/solde/solde_bloc.dart';
import '../../../../compte/presentation/bloc/solde/solde_event.dart';
import '../../../../compte/presentation/bloc/solde/solde_state.dart';
import '../../../../config/adapters/ui/bloc/config_bloc.dart';
import '../../../../config/adapters/ui/bloc/config_state.dart';
import '../../../../config/domain/models/config_keys.dart';
import '../../../presentation/pages/economie_widget.dart';




class  TirelireWidget extends StatelessWidget {
  //
  const  TirelireWidget({super.key, required this.start,
    required this.image,});
  final String start;
  final String? image;

  @override
  Widget build(BuildContext context) {
    //
    AppLocalizations traductions = AppLocalizations.of(context)!;
    //


    return InkWell(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        //  crossAxisAlignment: crossAxisAlignment,
        //CrossAxisAlignment.center,
        children: [

          //const SizedBox(height: 1),
//Images.tirelireImage
          Image.asset(image!, width: 120, height: 120),

          const SizedBox(height: 4),

//21234

        ],
      ),
    );
  }

}

