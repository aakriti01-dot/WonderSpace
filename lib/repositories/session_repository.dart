import '../models/session_model.dart';

abstract class SessionRepository {
  Future<String> createSession(SessionModel session);

  Stream<List<SessionModel>> watchSessions(String ownerUid);

  Future<SessionModel?> getSession(String ownerUid, String sessionId);

  Future<void> updateSession(SessionModel session);

  Future<void> deleteSession(String ownerUid, String sessionId);
}
