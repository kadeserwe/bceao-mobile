import 'package:flutter/material.dart';

class CtaWidget extends StatelessWidget {
  ///
  const CtaWidget({
    Key? key,
    required this.label,
    required this.action,
    this.icon,
    this.image,
  }) : super(key: key);

  final String label;
  final Function() action;
  final Icon? icon;
  final String? image;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        FloatingActionButton(
          onPressed: action,
          elevation: 0,

          heroTag: label,
          child: icon ??
              ImageIcon(
                AssetImage(image!),
                color: Theme.of(context).colorScheme.onBackground,
                size: 30,
              ),
        ),
        const SizedBox(height: 6),
        Text(
          label,
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ],
    );
  }
}
