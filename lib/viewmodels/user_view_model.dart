import 'package:flutter/foundation.dart';

import '../models/user_model.dart';
import '../models/user_role.dart';
import '../repositories/implementations/user_repository_impl.dart';
import '../repositories/user_repository.dart';

class UserViewModel extends ChangeNotifier {
  final UserRepository _repository;

  UserViewModel({UserRepository? repository})
    : _repository = repository ?? UserRepositoryImpl();

  UserModel? _user;
  bool _isLoading = false;
  String? _errorMessage;
  int _requestId = 0;

  UserModel? get user => _user;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  UserRole? get userRole => _user?.role;

  bool get isAccountActive => _user?.isActive ?? false;

  bool get hasAccess => _user != null && _user!.isActive;

  Future<UserModel?> loadUserProfile(String uid) async {
    final requestId = ++_requestId;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await _repository.getUserProfile(uid);

      if (requestId != _requestId) return null;

      _user = result;
      return _user;
    } catch (error) {
      if (requestId != _requestId) return null;

      _errorMessage = 'Unable to load user profile.';
      return null;
    } finally {
      if (requestId == _requestId) {
        _isLoading = false;
        notifyListeners();
      }
    }
  }

  Future<UserModel?> loadUserAccess(String uid) async {
    final requestId = ++_requestId;

    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final result = await _repository.getUserAccess(uid);

      if (requestId != _requestId) return null;

      _user = result;
      return _user;
    } catch (error) {
      if (requestId != _requestId) return null;

      _errorMessage = 'Unable to verify user access.';
      return null;
    } finally {
      if (requestId == _requestId) {
        _isLoading = false;
        notifyListeners();
      }
    }
  }

  void clearUser() {
    _requestId++;
    _user = null;
    _errorMessage = null;
    _isLoading = false;
    notifyListeners();
  }
}
