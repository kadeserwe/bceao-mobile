import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/di.dart';
import '../../../../../shared/widgets/loading_page.dart';
import '../../../domain/models/transaction_send_command.dart';
import '../../bloc/transaction_send/transaction_send_bloc.dart';
import '../../bloc/transaction_send/transaction_send_event.dart';
import 'transaction_form_page.dart';

/// Page tampon logique de redirection après scan d'un QR Code
class TransactionFormPageQrcode extends StatelessWidget {
  ///
  const TransactionFormPageQrcode({super.key, required this.command});

  final TransactionSendCommand command;

  @override
  Widget build(BuildContext context) {
    // Bloc de gestion des transactions
    TransactionSendBloc transactionSendBloc = TransactionSendBloc(
      Di.getTransactionInputPort(),
      Di.getCompteInputPort(),
      Di.getParticipantInputPort(),
      Di.getPermissionInputPort(),
    );

    if (command.amount?.value != null) {
      // Afficher page de vérification
      return const LoadingPage();
    } //
    else {
      // Afficher form pour la saisie du montant
      transactionSendBloc.add(
        TransactionSendDisplayFormEvent(command),
      );
      // Naviguer sur le formulaire de transaction
      return BlocProvider<TransactionSendBloc>.value(
        value: transactionSendBloc,
        child: const TransactionFormPage(),
      );
    }
  }
}
