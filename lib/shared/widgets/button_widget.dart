import 'package:flutter/material.dart';

class ButtonWidget extends StatelessWidget {
  ///
  const ButtonWidget({
    Key? key,
    required this.label,
    required this.action,
    this.icon,
  //  required this.backgroundColor,
    required this.width,
    required this.height,
    this.image,
  }) : super(key: key);

  final String label;
  final Function() action;
  final Icon? icon;
  final String? image;
  //final Color? backgroundColor;
  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.all(5.0),
          child: SizedBox(
            width: width,

            height: height,

            child: FloatingActionButton(

              onPressed: action,
              elevation: 0,

              heroTag: label,
              child: icon ??
                  ImageIcon(
                    AssetImage(image!),
                    color: Theme.of(context).colorScheme.onBackground,
                    size: 20,
                  ),
            ),
          ),
        ),

      ],
    );
  }
}
