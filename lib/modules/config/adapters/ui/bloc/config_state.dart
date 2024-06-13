import '../../../domain/models/config_params.dart';

abstract class ConfigState {
  // paramètre de configuration
  final ConfigParams configParams;
  const ConfigState(this.configParams);
}

/// La configuration a chargé
/// L'état de l'application après chargement de la configuration
class ConfigLoadedState extends ConfigState {
  //
  const ConfigLoadedState(super.configParams);
}
