import 'package:flutter/material.dart';

class MenuActionsWigetIcons extends StatelessWidget {
  ///
  const MenuActionsWigetIcons({super.key, required this.items});

  final List<MenuActionItem> items;

  @override
  Widget build(BuildContext context) {
    return  ListView.builder(
        padding: const EdgeInsets.all(0),
        itemCount: items.length,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          final item = items[index];

          return ListTile(
            title: item.buildTitle(context),
            subtitle: item.buildSubtitle(context),
           // leading: item.buildLeading(context),
            trailing:item.buildTrailing(context),
            onTap: item.onTap(),
          );
        },

    );
  }
}

class MenuActionItem {
  //
  MenuActionItem(
    this.icon,
    this.title,
    this.subtitle,
    this.action, {
    this.iconSize,
  });

  final String icon;
  final double? iconSize;

  final String title;

  final String subtitle;

  final Function() action;

  Widget buildTitle(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.headlineSmall,
    );
  }

  Widget buildSubtitle(BuildContext context) {
    return Text(
      subtitle,
      style: Theme.of(context).textTheme.displaySmall,
    );
  }

  // Widget buildLeading(BuildContext context) {
  //   return Container(
  //     width: 45,
  //     height: 45,
  //     decoration: BoxDecoration(
  //       shape: BoxShape.rectangle,
  //       color: Theme.of(context).colorScheme.background,
  //       borderRadius: const BorderRadius.all(Radius.circular(14.0)),
  //     ),
  //     child: Padding(
  //       padding: const EdgeInsets.all(10),
  //       child: ImageIcon(
  //         AssetImage(icon),
  //         color: Theme.of(context).colorScheme.onBackground,
  //         size: iconSize ?? 30,
  //       ),
  //     ),
  //   );
  // }

  Widget buildTrailing(BuildContext context) {
    return Container(
      width: 45,
      height: 45,
      decoration: BoxDecoration(
        shape: BoxShape.rectangle,
        color: Theme.of(context).colorScheme.background,
        borderRadius: const BorderRadius.all(Radius.circular(14.0)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(10),
        child: ImageIcon(
          AssetImage(icon),
          color: Theme.of(context).colorScheme.onBackground,
          size: iconSize ?? 30,
        ),
      ),
    );
  }

  void Function() onTap() => action;
}
