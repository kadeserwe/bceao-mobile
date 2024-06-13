import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:logger/logger.dart';

import '../../../../config/adapters/ui/bloc/config_bloc.dart';
import '../../../domain/models/permission_type.dart';
import '../../../ports/input/permission_input_port.dart';
import 'permissions_event.dart';
import 'permissions_state.dart';

class PermissionBloc extends Bloc<PermissionEvent, PermissionState> {
  //
  final logger = Logger();

  // Service de gestion des identifications
  final PermissionInputPort permissionInputPort;

  // Bloc de gestion de la configuration
  final ConfigBloc configBloc;

  // Bloc de gestion de la configuration
  final PermissionType permission;

  /// Constructeur
  PermissionBloc(this.permissionInputPort, this.configBloc, this.permission)
      : super(PermissionInitialState(permission)) //
  {
    // Demande de permission
    //on<AskPermissionEvent>(_onAskPermissionEvent);

    // Acceptation de permission
    on<AcceptPermissionEvent>(_onAcceptPermissionEvent);

    // Terminer la demande d'autorisation des permissions
    on<FinishPermissionEvent>(_onFinishPermissionEvent);
  }

  void _onAcceptPermissionEvent(
      AcceptPermissionEvent event, Emitter<PermissionState> emit) async {
    String name = event.permission.name.toUpperCase();
    await configBloc.configInputPort
        .modifier("PERMISSION_$name", event.acceptation ? "1" : "0");
    // Demander réellement la permission si accepté
    if (event.acceptation) {
      await permissionInputPort.grantPermission(event.permission);
    }

    // Apres avoir demandé pour notification, demander pour contact
    if (event.permission == PermissionType.notification) {
      emit(PermissionInitialState(PermissionType.contact));
    } else {
      emit(PermissionFinalState());
    }
  }

  void _onFinishPermissionEvent(
      FinishPermissionEvent event, Emitter<PermissionState> emit) {
    emit(PermissionFinalState());
  }
}
