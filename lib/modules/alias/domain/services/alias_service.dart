import '../../ports/input/alias_input_port.dart';
import '../../ports/output/alias_output_port.dart';
import '../models/alias.dart';
import '../models/alias_create_command.dart';
import '../models/alias_mbno_otp_command.dart';

/// Service contenant la logique de gestion des alias
class AliasService implements AliasInputPort {
  //
  final AliasOutputPort aliasOutputPort;

  /// Le service a besoin de [aliasOutputPort]
  const AliasService(this.aliasOutputPort);

  @override
  Future<Alias> creer(AliasCreateCommand aliasCommand) {
    return aliasOutputPort.creer(aliasCommand);
  }

  @override
  Future<Alias?> recuperer(String compte) async {
    return await aliasOutputPort.recuperer(compte);
  }

  @override
  Future<Alias> confirmer(AliasMbnoOtpCommand otp, AliasCreateCommand alias) {
    String otpCode = otp.value.join();
    return aliasOutputPort.confirmer(alias, otpCode);
  }

  @override
  Future<void> supprimer(String cle) async {
    return await aliasOutputPort.supprimer(cle);
  }
}
