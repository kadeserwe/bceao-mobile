import 'dart:ffi';

import 'package:flutter/material.dart';
import '../../../../../core/theme.dart';

class CtaNewWidget extends StatelessWidget {
  ///
  const CtaNewWidget({
    Key? key,
    required this.label,
    required this.action,
    required this.backgroundColor,
    required this.width,
    this.icon,
    this.image, this.foregroundColor,
  }) : super(key: key);

  final String label;
  final Function() action;
  final Icon? icon;
  final Color? backgroundColor;
  final double width;
  final Color ?foregroundColor;
  final String? image;


  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,

      children: [
      SizedBox(
      width: width,

      height: 40,


      child: FloatingActionButton.extended (

          onPressed: action,
          elevation: 0,
           backgroundColor: backgroundColor,
          foregroundColor:foregroundColor,
        //  heroTag: label,
          label: Text(label),
          icon: icon,

      ),
          // child: icon ??
          //     ImageIcon(
          //       AssetImage(image!),
          //       color: Theme.of(context).colorScheme.onBackground,
          //       size: 30,
          //     ),
        ),
        //const SizedBox(height: 6),
        // Text(
        //   label,
        //   style: Theme.of(context).textTheme.bodySmall,
        // ),
      ],
    );
  }
}
