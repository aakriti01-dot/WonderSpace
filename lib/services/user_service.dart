
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/user_role.dart';

class UserService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // CREATE USER PROFILE
  // Every newly registered account starts as a parent.
  Future<void> createUserProfile({
    required User user,
    required String fullName,
  }) async {
    await _firestore.collection('users').doc(user.uid).set({
      'uid': user.uid,
      'fullName': fullName,
      'email': user.email,
      'profileImage': user.photoURL,
      'createdAt': FieldValue.serverTimestamp(),
      'provider': user.providerData.isNotEmpty
          ? user.providerData.first.providerId
          : 'unknown',
      'role': UserRole.parent.value,
      'isActive': true,
    });
  }

  // GET USER PROFILE
  Future<DocumentSnapshot<Map<String, dynamic>>> getUserProfile(
      String uid,
      ) async {
    return await _firestore.collection('users').doc(uid).get();
  }

  // CHECK USER ROLE AND ACCOUNT STATUS
  // Missing or invalid permissions are rejected.
  Future<Map<String, dynamic>?> getUserAccess(String uid) async {
    final document = await getUserProfile(uid);

    if (!document.exists) {
      return null;
    }

    final data = document.data();

    if (data == null) {
      return null;
    }

    final role = data['role'];
    final isActive = data['isActive'];

    const validRoles = [
      'parent',
      'educator',
      'admin',
    ];

    if (role is! String || !validRoles.contains(role)) {
      return null;
    }

    if (isActive is! bool) {
      return null;
    }

    return {
      'role': role,
      'isActive': isActive,
    };
  }

  // CHECK WHETHER ACCOUNT IS ACTIVE
  Future<bool> isAccountActive(String uid) async {
    final access = await getUserAccess(uid);

    return access != null && access['isActive'] == true;
  }

  // GET USER ROLE

  Future<UserRole?> getUserRole(String uid) async {
    final access = await getUserAccess(uid);

    if (access == null || access['isActive'] != true) {
      return null;
    }

    switch (access['role']) {
      case 'parent':
        return UserRole.parent;
      case 'educator':
        return UserRole.educator;
      case 'admin':
        return UserRole.admin;
      default:
        return null;
    }
  }

}

