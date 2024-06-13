import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

import '../../../../../core/theme.dart';
import 'introduction_item.dart';
import 'introduction_page.dart';

class IntroductionPage extends StatelessWidget {
  //
  const IntroductionPage({super.key});

  ///
  @override
  Widget build(BuildContext context) {
    //
    final AppLocalizations localizations = AppLocalizations.of(context)!;

    // Légende affichée sous les vidéos
    final String legende = localizations.introductionLegende;

    final String lang = localizations.localeName;
    // Liste d'éléments d'introduction
    final List<IntroductionItem> itemList = [
      IntroductionItem(
        'assets/videos/onboarding_${lang}_1.mp4',
        legende,
        localizations.introductionItem1,
        0,
      ),
      IntroductionItem(
        'assets/videos/onboarding_${lang}_2.mp4',
        legende,
        localizations.introductionItem2,
        1,
      ),
      IntroductionItem(
        'assets/videos/onboarding_${lang}_3.mp4',
        legende,
        localizations.introductionItem3,
        2,
      ),
      IntroductionItem(
        'assets/videos/onboarding_${lang}_5.mp4',
        legende,
        localizations.introductionItem5,
        3,
      ),
      IntroductionItem(
        'assets/videos/onboarding_${lang}_6.mp4',
        legende,
        localizations.introductionItem6,
        4,
      ),
    ];
    final nbItems = itemList.length;
    // Marge horizontale
    const double paddingX = 20;
    // Largeur barre de progression
    double progressBarWidth =
        MediaQuery.of(context).size.width - (paddingX * 2);
    double progressBarItemWidth = (progressBarWidth / nbItems) - 4;

    // Commencer la construction de la page
    return Scaffold(
      backgroundColor: Themer.brownColor,
      body: SafeArea(
        // Lazy load page
        child: PageView.builder(
          itemCount: nbItems,
          itemBuilder: (context, index) {
            return IntroductionPageItem(
              item: itemList[index],
              pageSize: nbItems,
              progressBarWidth: progressBarItemWidth,
            );
          },
        ),
      ),
    );
  }
}
