import '../../domain/models/alias.dart';
import '../../domain/models/alias_create_command.dart';

abstract class AliasOutputPort {
  ///
  /// Récupèrer l'alias du compte [compte]
  ///
  Future<Alias?> recuperer(String compte);

  ///
  /// Créer l'alias de l'utilisateur
  ///
  Future<Alias> creer(AliasCreateCommand alias);

  ///
  /// Confirmer la création de l'alias de l'utilisateur
  ///
  Future<Alias> confirmer(AliasCreateCommand alias, String otp);

  /// Suppression d'un alias
  Future<void> supprimer(String cle);
}
