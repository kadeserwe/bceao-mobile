import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logger/logger.dart';
import 'package:pi_mobile_app/modules/transactions/domain/models/transaction_liste.dart';
import 'package:pi_mobile_app/shared/models/liste_meta.dart';

import '../../../../config/adapters/ui/bloc/config_bloc.dart';

import '../../../domain/models/transaction.dart';
import '../../../ports/input/transaction_input_port.dart';
import 'transaction_search_event.dart';
import 'transaction_search_state.dart';

class TransactionSearchBloc
    extends Bloc<TransactionSearchEvent, TransactionSearchState> {
  //
  final logger = Logger();

  // Bloc de gestion de la config
  final ConfigBloc configBloc;

  /// Service
  final TransactionInputPort transactionsInputPort;

  TransactionSearchBloc(this.configBloc, this.transactionsInputPort)
      : super(
          TransactionSearchInitialState(
            transactions: TransactionListe(
              data: [],
              meta: ListeMeta(total: 0, limit: 20),
            ),
          ),
        ) {
    // Pour recuperer la liste
    on<TransactionSearchListEvent>(_onTransactionSearchListEvent);
  }

  /// Quand on demande la liste des transactions
  Future<void> _onTransactionSearchListEvent(
    TransactionSearchListEvent event,
    Emitter<TransactionSearchState> emit,
  ) async {
    // Permet de savoir que la liste est en cours de rechargement
    // La liste à raffraichir devra être affichée et peut etre un indicateur
    emit(TransactionSearchLoadingState(
      transactions: state.transactions,
    ));
    // Appeler le service pour obtenir la liste
    // Pendant ce temps (TransactionSearchInitialState)
    // un skeleton devrait être affiché
    TransactionListe transactions = await _fetchList(
      event.compte,
      event.transactions,
      event.page,
      event.keyWord,
      event.categorie,
      event.sens,
      event.dateDebut,
      event.dateFin,
    );

    // Retourner la liste
    emit(TransactionSearchListState(
      transactions: transactions,
      keyWord: event.keyWord,
      categorie: event.categorie,
      sens: event.sens,
      dateDebut: event.dateDebut,
      dateFin: event.dateFin,
    ));
  }

  /// Permet de récupérer la liste des dernières transactions
  /// Initalement ou lors d'un refresh de la page
  Future<TransactionListe> _fetchList(
    compte,
    List<Transaction> listeActuelle,
    int? page,
    String? keyWord,
    String? categorie,
    String? sens,
    DateTime? dateDebut,
    DateTime? dateTime,
  ) async {
    // Paramètre Nombre de transactions à afficher

    int limit = 20;

    // String? sortBy;
    // if(transactionSearch?.filter?.dateDebut != null
    // && transactionSearch?.filter?.dateFin != null ){
    //   sortBy = "dateOperation[lf]=";
    //   transactionSearch!.filter!.dateDebut!.toIso8601String();
    // }

    // Récuperer la liste
    final response = await transactionsInputPort.search(
      compte: compte,
      limit: limit,
      page: page,
      sens: sens,
      categorie: categorie,
    );

    List<Transaction> transactions = listeActuelle;
    transactions.addAll(response.data);

    return await Future.delayed(const Duration(seconds: 1), () {
      return TransactionListe(
        data: transactions,
        meta: response.meta,
      );
    });
  }
}
