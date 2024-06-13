import 'package:flutter/material.dart';

import '../../../../core/assets.dart';
import '../../../../core/router.dart';
import '../../../../core/theme.dart';
import '../../../security/domain/models/connected_user.dart';

class HomeToolbarLeading extends StatelessWidget {
  //
  const HomeToolbarLeading({super.key, required this.user});

  final ConnectedUser user;

  @override
  Widget build(BuildContext context) {
    RoundedRectangleBorder border = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(40 / 3),
    );
    ShapeDecoration boxDecoration;
    Widget? child;
    if (user.avatar != null && user.avatar!.isNotEmpty) {
      boxDecoration = ShapeDecoration(
        color: Colors.transparent,
        shape: border,
        image: DecorationImage(
          image: NetworkImage(user.avatar!),
          fit: BoxFit.fill,
        ),
      );
      // Affiche que l'image
      child = null;
    } else {
      boxDecoration = ShapeDecoration(
        color: Themer.primaryLight,
        shape: border,
      );
      // Affiche les initiales
      child = Center(child: Text(user.initiales()));
    }
    return InkWell(
      onTap: () => AppRouter.push(
        context,
        AppRouter.profile,
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Avatar bouton profil
            Container(
              width: 40,
              height: 40,
              decoration: boxDecoration,
              child: child,
            ),
            // Logo SPI
            const SizedBox(width: 10),
            Container(
              height: 24,
              width: 71.98,
              decoration: const BoxDecoration(
                image: DecorationImage(
                  image: AssetImage(Images.logo),
                  fit: BoxFit.fill,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
