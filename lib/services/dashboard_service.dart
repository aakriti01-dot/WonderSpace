import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class DashboardService {
  final FirebaseFirestore _firestore;
  final FirebaseAuth _auth;

  DashboardService({FirebaseFirestore? firestore, FirebaseAuth? auth})
      : _firestore = firestore ?? FirebaseFirestore.instance,
        _auth = auth ?? FirebaseAuth.instance;

  String get _uid {
    final user = _auth.currentUser;

    if (user == null) {
      throw StateError('No user is logged in.');
    }

    return user.uid;
  }

  // USER PROFILE
  Future<Map<String, dynamic>?> getUserProfile() async {
    final doc = await _firestore.collection('users').doc(_uid).get();
    return doc.data();
  }

  // ACTIVE ACTIVITIES
  Future<List<Map<String, dynamic>>> getActivities() async {
    final snapshot = await _firestore
        .collection('activities')
        .where('isActive', isEqualTo: true)
        .get();

    return snapshot.docs.map((doc) {
      return {'id': doc.id, ...doc.data()};
    }).toList();
  }

  // ACTIVITIES BY CATEGORY
  Future<List<Map<String, dynamic>>> getActivitiesByCategory(
      String category,
      ) async {
    final snapshot = await _firestore
        .collection('activities')
        .where('isActive', isEqualTo: true)
        .where('category', isEqualTo: category)
        .get();

    return snapshot.docs.map((doc) {
      return {'id': doc.id, ...doc.data()};
    }).toList();
  }

  // ACTIVITIES FOR A CHILD'S AGE
  Future<List<Map<String, dynamic>>> getActivitiesForAge(int age) async {
    final snapshot = await _firestore
        .collection('activities')
        .where('isActive', isEqualTo: true)
        .where('minAge', isLessThanOrEqualTo: age)
        .get();

    return snapshot.docs
        .where((doc) {
      final maxAge = doc.data()['maxAge'];
      return maxAge is num && maxAge >= age;
    })
        .map((doc) => {'id': doc.id, ...doc.data()})
        .toList();
  }

  // COMPLETED ACTIVITIES FOR A SPECIFIC CHILD
  Future<List<Map<String, dynamic>>> getCompletedActivities({
    required String childId,
  }) async {
    final snapshot = await _firestore
        .collection('progress')
        .where('userId', isEqualTo: _uid)
        .where('childId', isEqualTo: childId)
        .where('status', isEqualTo: 'completed')
        .get();

    return snapshot.docs.map((doc) {
      return {'id': doc.id, ...doc.data()};
    }).toList();
  }

  // DASHBOARD STATISTICS FOR A SPECIFIC CHILD
  Future<Map<String, int>> getDashboardStats({required String childId}) async {
    final activities = await getActivities();

    final completed = await getCompletedActivities(childId: childId);

    return {
      'totalActivities': activities.length,
      'completedActivities': completed.length,
    };
  }

  // MARK AN ACTIVITY AS COMPLETED FOR A CHILD
  Future<void> completeActivity({
    required String activityId,
    required String childId,
    int score = 0,
  }) async {
    final progressCollection = _firestore.collection('progress');

    // Check whether this child already has a record for this activity.
    final existing = await progressCollection
        .where('userId', isEqualTo: _uid)
        .where('childId', isEqualTo: childId)
        .where('activityId', isEqualTo: activityId)
        .limit(1)
        .get();

    final progressData = {
      'activityId': activityId,
      'childId': childId,
      'userId': _uid,
      'score': score,
      'status': 'completed',
      'completedAt': FieldValue.serverTimestamp(),
    };

    if (existing.docs.isNotEmpty) {
      await existing.docs.first.reference.update(progressData);
    } else {
      await progressCollection.add(progressData);
    }
  }
}
