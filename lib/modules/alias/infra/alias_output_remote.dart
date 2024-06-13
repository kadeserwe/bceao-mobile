import 'package:logger/logger.dart';

import '../../../core/api.dart';
import '../domain/exceptions/invalid_otp_exception.dart';
import '../domain/exceptions/not_available_exception.dart';
import '../domain/models/alias.dart';
import '../domain/models/alias_create_command.dart';

class AliasOutputRemote {
  //
  static final logger = Logger();

  Future<Alias?> recuperer(String compte) async {
    try {
      final ApiResponse response = await Api.get('/alias/$compte');
      return response.data != null ? Alias.fromJson(response.data) : null;
    } //
    catch (e) {
      // Si l'api retourne 404 c'est qu'il y'a pas d'alias
      if (e is ApiException && e.error == ApiError.notFound) {
        return null;
      } // Sinon  c'est une erreur imprévisible qu'il faut notifier
      else {
        rethrow;
      }
    }
  }

  Future<Alias> creer(AliasCreateCommand alias) async {
    final ApiResponse response = await Api.post('/alias', data: alias.toJson());
    return Alias.fromJson(response.data);
  }

  Future<void> supprimer(String cle) async {
    await Api.delete('/alias/$cle');
  }

  Future<Alias> confirmer(AliasCreateCommand alias, String otp) async {
    try {
      Map<String, dynamic> request = alias.toJson();
      request.addAll({"otp": otp});
      final ApiResponse response = await Api.put(
        '/alias/${alias.phoneNumber!.value()}',
        data: request,
      );
      return Alias.fromJson(response.data);
    } //
    on ApiException catch (e) {
      if (e.error == ApiError.badRequest) {
        throw AliasInvalidOtpException(cause: e);
      } //
      else if (e.error == ApiError.forbidden) {
        // Le numéro de téléphone existe déjà
        throw AliasNotAvailableException(alias: alias, cause: e);
      } //
      else {
        rethrow;
      }
    }
  }
}
