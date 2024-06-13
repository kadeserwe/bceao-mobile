import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/services.dart';
import 'package:logger/logger.dart';

/// Simple API Mock interceptor
/// Only for demo purposes
class MockInterceptor extends Interceptor {
  //
  static final logger = Logger();
  static const _jsonDir = 'assets/json/';

  static const String httpGet = 'GET';
  static const String httpPost = 'POST';
  static const String httpDelete = 'DELETE';
  static const String httpPut = 'PUT';

  static Map<String, String> apiResponses = {
    "path": "jsonFile",
    //"/oauth2/userinfo": "security/get_connected_user.json",
    "/login": "security/get_connected_user.json",
    "/participants": "transferts/get_participants.json",
  };

  Future<dynamic> retrieveData(String resourcePath) async {
    final String data = await rootBundle.loadString(_jsonDir + resourcePath);
    final map = jsonDecode(data);
    return map;
  }

  @override
  void onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    // Réponse spécifique pour les requêtes /alias
    if (options.path.startsWith('/alias')) {
      return handler.resolve(await _alias(options));
    }
    // Réponse spécifique pour les requêtes sur les comptes
    else if (options.path.startsWith('/comptes')) {
      return handler.resolve(await _comptes(options));
    }
    // Réponse spécifique pour les requêtes sur les transactions
    else if (options.path.startsWith('/transferts')) {
      return handler.resolve(await _transferts(options));
    }
    //
    else {
      Response response;
      final filePath = apiResponses[options.path];
      if (filePath == null) {
        response = Response(
          statusCode: 404,
          requestOptions: options,
        );
      } //
      else {
        var map = await retrieveData(apiResponses[options.path]!);
        response = Response(
          data: map,
          statusCode: 200,
          requestOptions: options,
        );
      }
      return handler.resolve(response);
    }
  }

  /// Mock Alias Resource
  Future<Response> _alias(RequestOptions options) async {
    if (options.method == httpPost) {
      // Accédez au contenu du corps de la requête
      dynamic requestBody = options.data! as Map;
      String type = requestBody["type"];
      var data = await retrieveData(
          'alias/${options.method.toLowerCase()}_${options.path.substring(1)}_${type.toLowerCase()}.json');
      return await Future.delayed(
        const Duration(milliseconds: 500),
        () => Response(
          data: data,
          statusCode: 201,
          requestOptions: options,
        ),
      );
    } else if (options.method == httpPut) {
      dynamic requestBody = options.data! as Map;
      String cle = requestBody["cle"];

      // Simulate Bad request code otp invalide
      if (cle == "+2250788495430") {
        return Response(
          statusCode: 400,
          requestOptions: options,
        );
      }
      // Le numéro de téléphone existe déjà
      else if (cle == "+221775177020") {
        return Response(
          statusCode: 403,
          requestOptions: options,
        );
      }
      // Serveur indisponible
      else if (cle == "+221775177021") {
        return Response(
          statusCode: 503,
          requestOptions: options,
        );
      }
      //
      else {
        var data = await retrieveData('alias/post_alias_mbno.json');
        return Response(
          data: data,
          statusCode: 201,
          requestOptions: options,
        );
      }
    }
    // Delete alias
    else if (options.method == httpDelete) {
      return await Future.delayed(
        const Duration(milliseconds: 1000),
        () => Response(
          statusCode: 204,
          requestOptions: options,
        ),
      );
    }
    // Mock recupere alias user
    // Commenter pour forcer la création d'alias
    // else if (options.method == httpGet) {
    //   var data = await retrieveData('alias/get_alias.json');
    //   return Response(
    //     data: data,
    //     statusCode: 200,
    //     requestOptions: options,
    //   );
    // } //
    else {
      return Response(requestOptions: options, statusCode: 404);
    }
  }

  /// Mock Comptes Resource
  Future<Response> _comptes(RequestOptions options) async {
    if (options.method == httpGet) {
      String resource = options.path.endsWith("soldes") ? "solde" : "details";
      var data = await retrieveData('comptes/get_compte_$resource.json');
      return Response(
        data: data,
        statusCode: 200,
        requestOptions: options,
      );
    } //
    else {
      return Response(requestOptions: options, statusCode: 404);
    }
  }

  /// Mock Transferts Resource
  Future<Response> _transferts(RequestOptions options) async {
    if (options.method == httpGet) {
      var data = await retrieveData('transferts/get_transferts_recents.json');
      return await Future.delayed(
        const Duration(milliseconds: 1000),
        () => Response(
          data: data,
          statusCode: 200,
          requestOptions: options,
        ),
      );
    }
    // Initier un transfert
    else if (options.method == httpPost) {
      // Accédez au contenu du corps de la requête
      dynamic requestBody = options.data! as Map;
      String? responseFile;
      // Simuler paiement par qrcode
      if (requestBody["canal"] == "000") {
        responseFile = "post_transfert_qrcode";
      }
      // Simuler transfert par alias
      else if (requestBody["alias"] != null) {
        responseFile = "post_transfert_alias";
      }
      // Simuler transfert par iban
      else if (requestBody["iban"] != null) {
        responseFile = "post_transfert_iban";
      }
      // Simuler transfert par othr
      else if (requestBody["othr"] != null) {
        responseFile = "post_transfert_othr";
      }
      var data = await retrieveData(
        'transferts/$responseFile.json',
      );
      return await Future.delayed(
        const Duration(milliseconds: 300),
        () => Response(
          data: data,
          statusCode: 201,
          requestOptions: options,
        ),
      );
    } //
    else if (options.method == httpPut) {
      var data = await retrieveData('transferts/put_confirmation.json');
      return await Future.delayed(
        const Duration(milliseconds: 1000),
        () => Response(
          data: data,
          statusCode: 200,
          requestOptions: options,
        ),
      );
    } else {
      return Response(requestOptions: options, statusCode: 404);
    }
  }
}
