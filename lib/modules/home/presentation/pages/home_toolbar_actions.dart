import 'package:flutter/material.dart';
import '../../../../core/assets.dart';

class HomeToolbarActions {
  //
  const HomeToolbarActions();

  static List<IconButton> get(BuildContext context) {
    return [
      // Search
      IconButton(
        icon: const Icon(Icons.search),
        onPressed: () {
          //
        },
      ),
      // Budgets
      IconButton(
        icon: ImageIcon(
          const AssetImage(Images.iconAnalytique),
          color: Theme.of(context).colorScheme.onBackground,
          size: 24,
        ),
        onPressed: () {
          //
        },
      ),
      // Notifications
      IconButton(
        icon: const Icon(Icons.notifications_none_outlined),
        onPressed: () {
          //
        },
      ),
    ];
  }
}
