import 'package:cloud_firestore/cloud_firestore.dart';

import '../../models/user_model.dart';
import '../../models/user_role.dart';
import '../user_repository.dart';

class UserRepositoryImpl implements UserRepository {
  final FirebaseFirestore _firestore;

  UserRepositoryImpl({FirebaseFirestore? firestore})
    : _firestore = firestore ?? FirebaseFirestore.instance;

  CollectionReference<Map<String, dynamic>> get _users =>
      _firestore.collection('users');

  @override
  Future<void> createUserProfile(UserModel user) async {
    await _users.doc(user.uid).set(
      {
        ...user.toMap(),
        'createdAt': FieldValue.serverTimestamp(),
      },
      SetOptions(merge: true),
    );
  }

  @override
  Future<UserModel?> getUserProfile(String uid) async {
    final document = await _users.doc(uid).get();

    if (!document.exists) return null;

    final data = document.data();
    if (data == null) return null;

    try {
      return UserModel.fromMap(uid, data);
    } on FormatException {
      return null;
    } on ArgumentError {
      return null;
    }
  }

  @override
  Future<UserModel?> getUserAccess(String uid) async {
    final user = await getUserProfile(uid);

    if (user == null || !user.isActive) return null;

    return user;
  }

  @override
  Future<bool> isAccountActive(String uid) async {
    final user = await getUserProfile(uid);
    return user != null && user.isActive;
  }

  @override
  Future<UserRole?> getUserRole(String uid) async {
    final user = await getUserAccess(uid);
    return user?.role;
  }
}
