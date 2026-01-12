import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class SliderWidget extends StatefulWidget {
  ///
  const SliderWidget({
    Key? key ,

  }) : super(key: key);


  @override
  State<SliderWidget> createState() => _SliderWidgetState();
}

class _SliderWidgetState extends State<SliderWidget> {

  /// valeur par defaut
 double sliderValue = 10;


  String s = NumberFormat.currency().format(20);
  @override
  Widget build(BuildContext context) {
    return
      Column(
      // mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
         Row(
          // mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: EdgeInsets.only(
                    left: 20.0, top: 0, bottom: 1),
                child: Text('Economisé  $sliderValue%',
                    style: TextStyle(
                        fontWeight: FontWeight.bold)),
              ),
              Padding(
                  padding: EdgeInsets.only(
                      right: 35.0, top: 0, bottom: 1),
                  child: Text("1111112/333"))
            ]),

        SizedBox(
          height: 30,
          child: Slider(
                  value: sliderValue,
                  max: 100,
                 divisions: 10,
                 label: sliderValue.round().toString(),
                   onChanged: (double value) {
                setState(() {
                sliderValue = value;
          });
                },
          ),
        ),
        Row(
          // mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
        SizedBox(
          height: 30,
          child: Padding(
          padding: const EdgeInsets.only(
          left: 20.0, top: 0, bottom: 5),
          child: Text('Achevement: prevu  le 23 juin',style: Theme.of(context).textTheme.labelMedium)),
        )]),
        //  Icon(Icons.collections_bookmark_sharp),
        // Text('to add'),
      ],
    );
    //   Slider(
    //   value: sliderValue,
    //   max: 100,
    //   divisions: 5,
    //   label: sliderValue.round().toString(),
    //   onChanged: (double value) {
    //     setState(() {
    //       sliderValue = value;
    //     });
    //   },
    // );
  }
}
