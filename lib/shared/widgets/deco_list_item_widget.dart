import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../../../../core/assets.dart';
import '../../../../core/router.dart';
import '../../../../core/theme.dart';
import '../../../../shared/widgets/amount_widget.dart';

class DecoListItemWidget extends StatelessWidget {
  ///
  const DecoListItemWidget({super.key,});

  /// Liste des transactions à afficher
  //final Transaction transaction;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: const EdgeInsets.only(left: 10),
      leading: Stack(
        children: [
          const CircleAvatar(

            backgroundImage: AssetImage(Images.transactionAvatar2),
          ),

          Positioned(
            right: -2,
            bottom: -2,
            child: Container(
              width: 20,
              height: 20,
              decoration: ShapeDecoration(
                color: _getSensColor(context, "2"),
                shape: const CircleBorder(
                    side: BorderSide(width: 2, color: Colors.white)),
              ),
              child: Center(child: _getSensIcon(context, "2")),
            ),
          ),
        ],
      ),
      title: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Nom et prenoms du client
          Expanded(
            child: Text(
              "transaction.clientNom",
              style: Theme.of(context).textTheme.headlineSmall,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          // Montant
          Padding(
            padding: const EdgeInsets.only(left: 8),
            child: AmountWidget(
              montant: 100,
              showSymbol: false,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
        ],
      ),
      // Date d'irrévocabilité
      subtitle: Text("25:02:2025"
      //  DateFormat('d MMM, HH:mm').format(transaction.dateOperation!)
        //  ,
       , style: Theme.of(context)
            .textTheme
            .displaySmall!
            . //
            copyWith(color: Themer.neural04Color),
      ),
      onTap: ()
      {
        AppRouter.push(
          context,
          AppRouter.detailTresactions,
        //  params: transaction,
        );
      },
    );
  }
  Color _getSensColor(BuildContext context, String col ) {
    if (col== "1") {
      return Theme.of(context).colorScheme.error;
    } else if (col== "2" ) {
      return Themer.successColor;
    } else {
      return Themer.neural01Color;
    }
  }

  Icon? _getSensIcon(BuildContext context, String ico) {
    if (ico == "1") {
      return const Icon(Icons.arrow_back, size: 14, color: Colors.white);
    } else if (ico == "2") {
      return const Icon(Icons.arrow_forward, size: 14, color: Colors.white);
    } else {
      return null;
    }
  }


}
