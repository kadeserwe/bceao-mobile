import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import '../../../../../core/theme.dart';
import '../../../domain/models/transaction.dart';

class TransactionDetailPageTicket extends StatelessWidget {
  const TransactionDetailPageTicket({
    Key? key,
    required this.transaction,
    this.imgFilePath,
  }) : super(key: key);

  final Transaction transaction;
  final String? imgFilePath;

  @override
  Widget build(BuildContext context) {
    AppLocalizations traductions = AppLocalizations.of(context)!;

    return Visibility(
      visible: imgFilePath == null,
      replacement: InkWell(
        onTap: () async {
          // visualiserTicket(context, imgFilePath!);
        },
        child: ClipRRect(
          borderRadius:
              BorderRadius.circular(8.0), // Ajustez le rayon selon vos besoins
          child: Image.file(
            File(imgFilePath ?? ''),
            width: 30,
            height: 40,
            fit: BoxFit.cover,
          ),
        ),
      ),
      child: TextButton.icon(
        onPressed: () async {
          // Action à effectuer lorsque le bouton est pressé
          /*    takeSnapshot().then((value) {
                                          if (value != null) {
                                           context
                                                .read<TransactionDetailsBloc>()
                                                .add(ChargerTicketDeCaisseEvent(
                                                    transaction.end2endId,
                                                    value));
                                          }
                                        }
                                        );*/
        },
        // Icône du bouton (remplace 'Icons.add' par l'icône souhaitée)
        icon: const Icon(Icons.camera_alt_outlined, color: Themer.amberColor),
        label: Text(
          traductions.transactionDetailsTeleverser,
          style: Theme.of(context)
              .textTheme
              .bodyLarge!
              .copyWith(color: Themer.amberColor),
        ), // Texte du bouton
      ),
    );
  }
}
