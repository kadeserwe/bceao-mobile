import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

import '../../../../core/assets.dart';
import '../../../../core/router.dart';

class HomeBottomNavigationBar extends StatelessWidget {
  ///
  const HomeBottomNavigationBar({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 100,
      padding: const EdgeInsets.only(bottom: 20),
      color: Colors.transparent,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
              padding: const EdgeInsets.symmetric(horizontal: 3),
              height: 56,
              decoration: ShapeDecoration(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(18),
                ),
                shadows: const [
                  BoxShadow(
                    color: Color(0xFFF0F0EC),
                    blurRadius: 8.0, // soften the shadow
                    spreadRadius: 0.0, //extend the shadow
                    offset: Offset(
                      8.0, // Move to right 5  horizontally
                      8.0, // Move to bottom 5 Vertically
                    ), // Shadow position
                  ),
                ],
              ),
              child: Row(
                children: [
                  // Home
                  FloatingActionButton.small(
                    onPressed: () => AppRouter.go(context, AppRouter.home),
                    elevation: 0,
                    heroTag: "home",
                    child: SvgPicture.asset(
                      Images.homeFooterHome,
                      width: 24,
                      height: 24,
                    ),
                  ),
                  // QR Code
                  FloatingActionButton.small(
                    onPressed: () =>
                        AppRouter.push(context, AppRouter.qrcodeScan),
                    elevation: 0,
                    heroTag: "qrcode",
                    backgroundColor: Theme.of(context).colorScheme.background,
                    child: ImageIcon(
                      const AssetImage(Images.homeFooterQrcode),
                      color: Theme.of(context).colorScheme.onBackground,
                      size: 24,
                    ),
                  ),
                  // Send transfer
                  FloatingActionButton.small(
                    onPressed: () =>
                        AppRouter.push(context, AppRouter.transactionSend),
                    elevation: 0,
                    heroTag: "transfer",
                    backgroundColor: Theme.of(context).colorScheme.background,
                    child: ImageIcon(
                      const AssetImage(Images.homeFooterTransfer),
                      color: Theme.of(context).colorScheme.onBackground,
                      size: 24,
                    ),
                  ),
                ],
              )),
        ],
      ),
    );
  }
}
