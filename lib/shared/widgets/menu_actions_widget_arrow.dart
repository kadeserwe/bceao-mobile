import 'package:flutter/material.dart';

class MenuActionsWidgetArrow extends StatelessWidget {
  ///
  const MenuActionsWidgetArrow({super.key, required this.items});

  final List<MenuActionItemArrow> items;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListView.builder(
        padding: const EdgeInsets.all(0),
        itemCount: items.length,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemBuilder: (context, index) {
          final item = items[index];

          return ListTile(
            title: item.buildTitle(context),
            subtitle: item.buildSubtitle(context),
            leading: item.buildLeading(context),
            trailing: item.buildTrailing(context),
            // const Icon(Icons.arrow_forward_ios_rounded,
            //    color: Colors.black12),
           // item.buildTrailing(context),
            onTap: item.onTap(),
          );
        },
      ),
    );
  }
}

class MenuActionItemArrow {
  //
  MenuActionItemArrow(
    this.icon,
    this.title,
    this.subtitle,
    this.icon1,
    this.action, {
    this.iconSize,
  });

  final String icon;
  final String  icon1;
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



  Widget buildLeading(BuildContext context) {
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
          size: iconSize ?? 5,
        ),
      ),
    );
  }

  Widget buildTrailing(BuildContext context) {
    return SizedBox(
      width: 20,
      height: 20,
      // decoration: BoxDecoration(
      //   shape: BoxShape.rectangle,
      //   color: Theme.of(context).colorScheme.background,
      //   borderRadius: const BorderRadius.all(Radius.circular(14.0)),
      // ),
      //   child: Padding(
      //   padding: const EdgeInsets.only( bottom: 5.0),
      child: ImageIcon(

        AssetImage(icon1),

        color: Theme.of(context).colorScheme.onBackground,
        size: iconSize ?? 5.0,
      ),
      //  ),
    );
  }


  void Function() onTap() => action;
}
