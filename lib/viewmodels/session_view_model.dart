import 'dart:async';

import 'package:flutter/foundation.dart';

import '../models/session_model.dart';
import '../repositories/implementations/session_repository_impl.dart';
import '../repositories/session_repository.dart';
import '../services/session_service.dart';

class SessionViewModel extends ChangeNotifier {
  final SessionService _service;

  SessionViewModel({
    SessionRepository? repository,
  }) : _service = SessionService(
          repository ?? SessionRepositoryImpl(),
        );

  List<SessionModel> _sessions = [];
  bool _isLoading = false;
  bool _isSaving = false;
  String? _errorMessage;

  StreamSubscription<List<SessionModel>>? _sessionsSubscription;
  bool _isDisposed = false;

  List<SessionModel> get sessions => List.unmodifiable(_sessions);
  bool get isLoading => _isLoading;
  bool get isSaving => _isSaving;
  String? get errorMessage => _errorMessage;

  void _notify() {
    if (!_isDisposed) {
      notifyListeners();
    }
  }

  Future<void> loadSessions() async {
    await _sessionsSubscription?.cancel();

    _isLoading = true;
    _errorMessage = null;
    _notify();

    try {
      _sessionsSubscription = _service.watchSessions().listen(
        (sessions) {
          _sessions = sessions;
          _isLoading = false;
          _errorMessage = null;
          _notify();
        },
        onError: (error) {
          _isLoading = false;
          _errorMessage = 'Unable to load planned sessions.';
          _notify();
        },
      );
    } catch (error) {
      _isLoading = false;
      _errorMessage = 'Unable to load planned sessions.';
      _notify();
    }
  }

  Future<String?> createSession({
    required List<String> childIds,
    required String activityId,
    required String activityTitle,
    required DateTime scheduledAt,
    required int durationMinutes,
    String notes = '',
  }) async {
    _isSaving = true;
    _errorMessage = null;
    _notify();

    try {
      final sessionId = await _service.createSession(
        childIds: childIds,
        activityId: activityId,
        activityTitle: activityTitle,
        scheduledAt: scheduledAt,
        durationMinutes: durationMinutes,
        notes: notes,
      );

      return sessionId;
    } catch (error) {
      _errorMessage = error.toString();
      return null;
    } finally {
      _isSaving = false;
      _notify();
    }
  }

  Future<bool> updateSession(SessionModel session) async {
    _isSaving = true;
    _errorMessage = null;
    _notify();

    try {
      await _service.updateSession(session);
      return true;
    } catch (error) {
      _errorMessage = error.toString();
      return false;
    } finally {
      _isSaving = false;
      _notify();
    }
  }

  Future<bool> deleteSession(String sessionId) async {
    _isSaving = true;
    _errorMessage = null;
    _notify();

    try {
      await _service.deleteSession(sessionId);
      return true;
    } catch (error) {
      _errorMessage = error.toString();
      return false;
    } finally {
      _isSaving = false;
      _notify();
    }
  }

  void clearError() {
    _errorMessage = null;
    _notify();
  }

  @override
  void dispose() {
    _isDisposed = true;
    _sessionsSubscription?.cancel();
    super.dispose();
  }
}
