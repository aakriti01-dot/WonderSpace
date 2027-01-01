import 'package:cloud_firestore/cloud_firestore.dart';

import '../../models/activity_model.dart';
import '../activity_repository.dart';

class ActivityRepositoryImpl implements ActivityRepository {
  final FirebaseFirestore _firestore;

  ActivityRepositoryImpl({
    FirebaseFirestore? firestore,
  }) : _firestore = firestore ?? FirebaseFirestore.instance;

  @override
  Future<List<ActivityModel>> getPublishedActivities() async {
    final snapshot = await _firestore
        .collection('activities')
        .where('status', isEqualTo: 'published')
        .get();

    final activities = <ActivityModel>[];

    for (final document in snapshot.docs) {
      final data = document.data();

      if (!_isValidActivity(data)) continue;

      activities.add(ActivityModel.fromMap(document.id, data));
    }

    activities.sort(
      (first, second) => first.title.compareTo(second.title),
    );

    return activities;
  }

  bool _isValidActivity(Map<String, dynamic> data) {
    return data['title'] is String &&
        (data['title'] as String).trim().isNotEmpty &&
        data['library'] is String &&
        data['setting'] is String &&
        data['minAge'] is int &&
        data['maxAge'] is int &&
        data['minutes'] is int &&
        data['minPlayers'] is int &&
        data['maxPlayers'] is int &&
        data['materials'] is String &&
        data['instructions'] is String &&
        data['revision'] is int;
  }
}
