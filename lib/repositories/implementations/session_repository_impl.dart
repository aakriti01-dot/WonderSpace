import 'package:cloud_firestore/cloud_firestore.dart';

import '../../models/session_model.dart';
import '../session_repository.dart';

class SessionRepositoryImpl implements SessionRepository {
  final FirebaseFirestore _firestore;

  SessionRepositoryImpl({FirebaseFirestore? firestore})
      : _firestore = firestore ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> _sessions(String ownerUid) {
    return _firestore
        .collection('users')
        .doc(ownerUid)
        .collection('sessions');
  }

  @override
  Future<String> createSession(SessionModel session) async {
    final document = _sessions(session.ownerUid).doc();

    await document.set({
      ...session.toMap(),
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });

    return document.id;
  }

  @override
  Stream<List<SessionModel>> watchSessions(String ownerUid) {
    return _sessions(ownerUid)
        .orderBy('scheduledAt')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((document) {
        return SessionModel.fromMap(document.id, document.data());
      }).toList();
    });
  }

  @override
  Future<SessionModel?> getSession(
    String ownerUid,
    String sessionId,
  ) async {
    final document = await _sessions(ownerUid).doc(sessionId).get();

    if (!document.exists) return null;

    final data = document.data();
    if (data == null) return null;

    return SessionModel.fromMap(document.id, data);
  }

  @override
  Future<void> updateSession(SessionModel session) async {
    if (session.id.isEmpty || session.ownerUid.isEmpty) {
      throw ArgumentError('Session ID and owner ID are required.');
    }

    await _sessions(session.ownerUid).doc(session.id).update({
      ...session.toMap(),
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  @override
  Future<void> deleteSession(
    String ownerUid,
    String sessionId,
  ) async {
    await _sessions(ownerUid).doc(sessionId).delete();
  }
}
