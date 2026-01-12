import 'package:flutter/widgets.dart';

import '../../core/theme.dart';

/// Conteneur personnalisé utilisé pour les pages
class MyPageContainer1 extends StatelessWidget {
  final Widget child;

  /// Le padding est le même pour toutes les pages
  const MyPageContainer1({super.key, required this.child});

  @override
  Widget build(BuildContext context) {
    return Container(
      //color: Theme.of(context).colorScheme.background,
      //margin: EdgeInsets.fromLTRB(00, 10, 0, 10),
     // color:  Themer.primaryLight,
      padding: const EdgeInsets.symmetric(horizontal: 0),
      child: child,

    );
  }
}
