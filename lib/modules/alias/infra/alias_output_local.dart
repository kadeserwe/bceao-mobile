import 'package:logger/logger.dart';

import '../../../core/storage.dart';
import '../domain/models/alias.dart';

class AliasOutputLocal {
  ///
  static final logger = Logger();

  ///
  static const String collectionId = "alias";

  Future<void> enregistrer(Alias alias) async {
    await AppStorage.save(collectionId, alias.compte, alias.toJson());
  }

  Future<Alias?> recuperer(String cle) async {
    return await AppStorage.get(
        collectionId, cle, (json) => Alias.fromJson(json));
  }

  Future<void> supprimer(String cle) async {
    await AppStorage.delete(collectionId, cle,);
  }
}
