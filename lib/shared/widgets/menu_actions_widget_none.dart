import 'package:flutter/material.dart';

class MenuActionsWidgetNone extends StatelessWidget {
  ///
  const MenuActionsWidgetNone({super.key, required this.items});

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
            leading: item.buildLeading(context),
            trailing: item.buildTrailing(context),
            //const Icon(Icons.arrow_forward_ios_rounded,
           //     color: Colors.black12),
            onTap: item.onTap(),
          );
        },
     // ),
    );
  }
}

class MenuActionItem {
  //
  MenuActionItem(
    this.icon,
    this.title,
    this.subtitle,
      this.icon2,
   // this.trailing,
    this.action, {
    this.iconSize,
  });

  final String icon;
  final String icon2;
  final double? iconSize;

  final String title;

  final String subtitle;
  //final String  trailing;
  final Function() action;

  Widget buildTitle(BuildContext context) {
    return Text(
      title,
      style: Theme.of(context).textTheme.displayLarge,
    );
  }

  Widget buildSubtitle(BuildContext context) {
    return Text(
      subtitle,
      style: Theme.of(context).textTheme.labelMedium,
    );
  }



  Widget buildLeading(BuildContext context) {
    return SizedBox(
      width: 20,
      height: 20,

      // decoration: BoxDecoration(
      //   shape: BoxShape.rectangle,
      //   color: Theme.of(context).colorScheme.background,
      //   borderRadius: const BorderRadius.all(Radius.circular(14.0)),
      // ),
       child: Padding(
         padding: const EdgeInsets.symmetric( vertical: 1.0, horizontal: 2.0),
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

          AssetImage(icon2),

          color: Theme.of(context).colorScheme.onBackground,
          size: iconSize ?? 5.0,
        ),
    //  ),
    );
  }


  void Function() onTap() => action;
}
