import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/assets.dart';
import '../../../../core/router.dart';
import '../../../../core/theme.dart';
import '../../../../shared/widgets/amount_widget.dart';
import 'button_widget.dart';
import 'cta_n_widget.dart';
import 'cta_widget.dart';

class ListItemWidget extends StatelessWidget {
  ///
  const ListItemWidget({super.key,});



  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.only(left: 10),

      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Nom et prenoms du client
          Expanded(
            child: TextField (
              keyboardType: TextInputType.text,
              style: Theme.of(context).textTheme.displayLarge,
              decoration: InputDecoration(

                prefixIcon: IconButton(
                  icon: const Icon(Icons.search, color: Themer.neural03Color),
                  onPressed: () {
                    //
                  },
                ),
                filled: true,
                border: InputBorder.none,
                hintText: "Recherche",
                hintStyle: Theme.of(context)
                    .textTheme
                    .displayMedium! //
                    .copyWith(color: Themer.neural03Color),
              ),
              onChanged: (value) {
               // contactBloc.add(ContactSearchEvent(value));
              },
              onSubmitted: (value) {
              //  logger.i('search $value');
              },
            ),
          ),

        ],
      ),

      trailing:Padding(
        padding: const EdgeInsets.only(right: 8),
        child: ButtonWidget(
          icon: const Icon(Icons.call_split, size: 30),
          label: "",
          height:45,
          width:45,
          action: () =>"" ,

        ),
      ),


    );
  }



}
