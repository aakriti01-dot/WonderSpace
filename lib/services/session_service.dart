import 'package:firebase_auth/firebase_auth.dart';

import '../models/session_model.dart';
import '../repositories/session_repository.dart';

class SessionService {
  final SessionRepository _repository;
  final FirebaseAuth _auth;

  SessionService(
    this._repository, {
    FirebaseAuth? auth,
  }) : _auth = auth ?? FirebaseAuth.instance;

  String get _uid {
    final user = _auth.currentUser;

    if (user == null) {
      throw StateError('No user is logged in.');
    }

    return user.uid;
  }

  void _validateSession({
    required List<String> childIds,
    required String activityId,
    required String activityTitle,
    required int durationMinutes,
  }) {
    if (childIds.isEmpty) {
      throw ArgumentError('Please select at least one child.');
    }

    if (childIds.any((id) => id.trim().isEmpty)) {
      throw ArgumentError('Invalid child selection.');
    }

    if (activityId.trim().isEmpty) {
      throw ArgumentError('Please select an activity.');
    }

    if (activityTitle.trim().isEmpty) {
      throw ArgumentError('Activity title is required.');
    }

    if (durationMinutes < 1 || durationMinutes > 180) {
      throw ArgumentError('Duration must be between 1 and 180 minutes.');
    }
  }

  Future<String> createSession({
    required List<String> childIds,
    required String activityId,
    required String activityTitle,
    required DateTime scheduledAt,
    required int durationMinutes,
    String notes = '',
  }) async {
    _validateSession(
      childIds: childIds,
      activityId: activityId,
      activityTitle: activityTitle,
      durationMinutes: durationMinutes,
    );

    final session = SessionModel(
      id: '',
      ownerUid: _uid,
      childIds: childIds.toSet().toList(),
      activityId: activityId.trim(),
      activityTitle: activityTitle.trim(),
      scheduledAt: scheduledAt,
      durationMinutes: durationMinutes,
      notes: notes.trim(),
    );

    return _repository.createSession(session);
  }

  Stream<List<SessionModel>> watchSessions() {
    return _repository.watchSessions(_uid);
  }

  Future<SessionModel?> getSession(String sessionId) {
    return _repository.getSession(_uid, sessionId);
  }

  Future<void> updateSession(SessionModel session) async {
    if (session.ownerUid != _uid) {
      throw StateError('You cannot update another user’s session.');
    }

    _validateSession(
      childIds: session.childIds,
      activityId: session.activityId,
      activityTitle: session.activityTitle,
      durationMinutes: session.durationMinutes,
    );

    await _repository.updateSession(session);
  }

  Future<void> deleteSession(String sessionId) {
    if (sessionId.trim().isEmpty) {
      throw ArgumentError('Session ID is required.');
    }

    return _repository.deleteSession(_uid, sessionId);
  }
}
