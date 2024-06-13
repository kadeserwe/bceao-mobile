import 'package:flutter_bloc/flutter_bloc.dart';

import 'categorie_event.dart';
import 'categorie_state.dart';

class CategorieBloc extends Bloc<CategorieEvent, CategorieState> {
  CategorieBloc() : super(CategorieInitial()) {
    on<CategorieEvent>((event, emit) {
      //
    });
  }
}
