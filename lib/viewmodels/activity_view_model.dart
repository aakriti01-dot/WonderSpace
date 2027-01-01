import 'package:flutter/foundation.dart';

import '../models/activity_model.dart';
import '../repositories/activity_repository.dart';
import '../repositories/implementations/activity_repository_impl.dart';

class ActivityViewModel extends ChangeNotifier {
  final ActivityRepository _repository;

  ActivityViewModel({
    ActivityRepository? repository,
  }) : _repository = repository ?? ActivityRepositoryImpl();

  List<ActivityModel> _activities = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<ActivityModel> get activities => List.unmodifiable(_activities);
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> loadActivities() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _activities = await _repository.getPublishedActivities();
    } catch (error) {
      _errorMessage = 'Unable to load activities. Please try again.';
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}