
import 'package:cloud_firestore/cloud_firestore.dart';

import '../models/profile_model.dart';

class ProfileDatabaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _usersCollection {
    return _firestore.collection('users');
  }

  // Create a new user profile.
  Future<void> createProfile(ProfileModel profile) async {
    await _usersCollection.doc(profile.uid).set(
      profile.toMap(),
      SetOptions(merge: true),
    );
  }

  // Get a user's profile once.
  Future<ProfileModel?> getProfile(String uid) async {
    final document = await _usersCollection.doc(uid).get();

    if (!document.exists || document.data() == null) {
      return null;
    }

    return ProfileModel.fromMap(document.data()!, document.id);
  }

  // Listen for profile changes in real time.
  Stream<ProfileModel?> watchProfile(String uid) {
    return _usersCollection.doc(uid).snapshots().map((document) {
      if (!document.exists || document.data() == null) {
        return null;
      }

      return ProfileModel.fromMap(document.data()!, document.id);
    });
  }

  // Update an existing user profile.
  Future<void> updateProfile(ProfileModel profile) async {
    await _usersCollection
        .doc(profile.uid)
        .set(profile.toMap(), SetOptions(merge: true));
  }

  // Delete a user's profile.
  Future<void> deleteProfile(String uid) async {
    await _usersCollection.doc(uid).delete();
  }
}

