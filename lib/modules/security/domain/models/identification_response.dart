import 'biometric_method.dart';

class IdentificationResponse {
  //

  IdentificationResponse({
    required this.passed,
    this.error,
    required this.methods,
  });
  final bool passed;
  final IdentificationResponseError? error;
  final List<BiometricMethod> methods;
}

/// Types d'erreurs possibles lors de l'identification
enum IdentificationResponseError {
  //
  pinIncorrect,
  pinNotExist;
}
