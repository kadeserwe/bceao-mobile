import '../../../domain/models/permission_type.dart';

abstract class PermissionState {
  const PermissionState();
}

/// Etat initial
final class PermissionInitialState extends PermissionState {
  PermissionInitialState(this.permission);
  final PermissionType permission;
}

// /// Etat initial
// final class PermissionAskedState extends PermissionState {
//   PermissionAskedState(this.permission);
//   // Biometry
//   final PermissionType permission;
// }

/// Etat final
final class PermissionFinalState extends PermissionState {
  PermissionFinalState();
}
