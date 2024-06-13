import '../../domain/models/alias.dart';
import '../../domain/models/alias_create_command.dart';
import '../../domain/models/alias_mbno_otp_command.dart';

abstract class AliasInputPort {
  //
  /// Récupèrer l'alias de l'utilisateur
  ///
  Future<Alias?> recuperer(String compte);

  //
  /// Créer l'alias de l'utilisateur
  ///
  Future<Alias> creer(AliasCreateCommand alias);

  //
  /// Confirmer la création de l'alias type MBNO en envoyant le code OTP reçu
  ///
  Future<Alias> confirmer(AliasMbnoOtpCommand otp, AliasCreateCommand alias);

  /// Suppression d'un alias
  Future<void> supprimer(String cle);
}
