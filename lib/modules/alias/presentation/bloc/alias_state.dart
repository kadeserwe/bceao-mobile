import '../../domain/models/alias.dart';
import '../../domain/models/alias_create_command.dart';
import '../../domain/models/alias_error.dart';

abstract class AliasState {
  const AliasState();
}

class AliasInitialState extends AliasState {
  const AliasInitialState();
}

/// Etat quand on a pu recupérer l'alias
class AliasExistState extends AliasState {
  //
  const AliasExistState(this.alias);

  final Alias alias;
}

/// Etat quand l'alias n'existe pas
class AliasNotExistState extends AliasState {}

/// Etat quand on initie la creation d'un alias
class AliasCreatingState extends AliasState {
  //
  final AliasCreateCommand values;

  AliasCreatingState(this.values);
}

/// Etat quand la creation d'un alias à échouée
class AliasFetchErrorState extends AliasState {
  //
  final String compte;
  // Erreur
  final AliasError? error;

  AliasFetchErrorState(this.compte, this.error);
}

/// Etat quand la creation d'un alias à reussie
class AliasCreationSuccessState extends AliasState {}

/// Etat quand la creation d'un alias à échouée
class AliasCreationErrorState extends AliasState {
  //
  final AliasCreateCommand values;
  // Erreur
  final AliasError? error;

  AliasCreationErrorState(this.error, this.values);
}

/// Etat quand on est entrain de créer un alias de type MBNO
class AliasMBNOCreationState extends AliasState {
  final AliasCreateCommand values;

  AliasMBNOCreationState(this.values);
}

/// Etat quand on lance l'envoi du code pin
class AliasMBNOVerificationState extends AliasState {
  //
  final AliasCreateCommand values;
  // Code PIN
  final List<int> otpCode;
  // Erreur
  final AliasError? error;

  AliasMBNOVerificationState(this.values, this.otpCode, this.error);
}

/// Etat quand initie la vérification du code otp
class AliasMBNOVerificationLoadingState extends AliasState {}

/// Etat quand on initie la suppression d'un alias
class AliasDeletingState extends AliasState {
  AliasDeletingState();
}

/// Etat quand la suppression d'un alias à échouée
class AliasDeleteErrorState extends AliasState {
  //
  final String error;

  AliasDeleteErrorState(this.error);
}
