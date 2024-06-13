import 'package:logger/logger.dart';
import 'package:pi_mobile_app/core/api.dart';
import 'package:pi_mobile_app/modules/alias/domain/exceptions/alias_retrieve_exception.dart';

import '../domain/models/alias.dart';
import '../domain/models/alias_create_command.dart';
import '../ports/output/alias_output_port.dart';
import 'alias_output_local.dart';
import 'alias_output_remote.dart';

class AliasOutputRepository implements AliasOutputPort {
  ///
  static final logger = Logger();

  /// Pour recuperer les données localement
  final AliasOutputLocal repoLocal = AliasOutputLocal();

  /// Pour enregistrer les données sur la base en ligne
  final AliasOutputRemote repoRemote = AliasOutputRemote();

  @override
  Future<Alias?> recuperer(String compte) async {
    try {
      Alias? alias = await repoRemote.recuperer(compte);
      if (alias != null) {
        repoLocal.enregistrer(alias);
      }
      return alias;
    } catch (e) {
      logger.e("Erreur serveur", error: e);
      Alias? alias = await repoLocal.recuperer(compte);
      throw AliasRetrieveException(
        alias: alias,
        error: e is ApiException ? e.error : e,
      );
    }
  }

  @override
  Future<Alias> creer(AliasCreateCommand alias) async {
    Alias response = await repoRemote.creer(alias);
    repoLocal.enregistrer(response);
    return response;
  }

  @override
  Future<Alias> confirmer(AliasCreateCommand alias, String otp) async {
    Alias response = await repoRemote.confirmer(alias, otp);
    repoLocal.enregistrer(response);
    return response;
  }

  @override
  Future<void> supprimer(String cle) async {
    await repoRemote.supprimer(cle);
    repoLocal.supprimer(cle);
  }
}
