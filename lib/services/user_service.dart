
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/user_profile.dart';

class UserService {
  UserService({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  final FirebaseFirestore _firestore;

  Future<void> createUserProfile({
    required User user,
    required String fullName,
  }) async {
    final reference = _firestore.collection('users').doc(user.uid);
    await _firestore.runTransaction<void>((transaction) async {
      if ((await transaction.get(reference)).exists) return;
      transaction.set(reference, {
        'uid': user.uid,
        'fullName': fullName,
        'email': user.email,
        'profileImage': user.photoURL,
        'createdAt': FieldValue.serverTimestamp(),
        'provider': user.providerData.isNotEmpty
            ? user.providerData.first.providerId
            : 'unknown',
        'role': 'parent',
        'isActive': true,
      });
    });
  }

  Future<void> ensureUserProfile(User user) async {
    final snapshot = await getUserProfile(user.uid);
    if (snapshot.exists) return;
    await createUserProfile(
      user: user,
      fullName: user.displayName?.trim() ?? '',
    );
  }

  Future<UserProfile?> loadProfile(String uid) async {
    final data = (await getUserProfile(uid)).data();
    return data == null ? null : UserProfile.fromRecord(data);
  }

  Future<DocumentSnapshot<Map<String, dynamic>>>
  getUserProfile(String uid) async {
    return await _firestore
        .collection('users')
        .doc(uid)
        .get();
  }
}
