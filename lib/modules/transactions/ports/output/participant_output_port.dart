import '../../domain/models/participant.dart';

abstract class ParticipantOutputPort {
  //
  /// Recuperer la liste des participants
  Future<List<Participant>> list();
}
