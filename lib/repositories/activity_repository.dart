import '../models/activity_model.dart';

abstract class ActivityRepository {
  Future<List<ActivityModel>> getPublishedActivities();
}
