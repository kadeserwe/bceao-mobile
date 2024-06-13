import 'package:flutter/material.dart';

import '../../../../core/router.dart';
import '../../../../shared/widgets/my_page_container.dart';
import '../../domain/models/categorie.dart';
import 'categorie_liste_default_widget.dart';

class CategorieSelectPage extends StatelessWidget {
  ///
  const CategorieSelectPage({super.key});

  @override
  Widget build(BuildContext context) {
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
            child: Column(
              children: [
                // Catégories personnalisées

                // Catégories par défaut
                CategorieListeDefaultWidget(
                  onSelectionChanged: (Categorie? categorie) {
                    if (categorie != null) {
                      debugPrint("${categorie.toJson()}");
                      AppRouter.pop(context, value: categorie);
                    }
                  },
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
