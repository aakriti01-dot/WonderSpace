import 'package:cloud_firestore/cloud_firestore.dart';

import 'user_role.dart';

class UserModel {
  final String uid;
  final String fullName;
  final String email;
  final String? profileImage;
  final String provider;
  final UserRole role;
  final bool isActive;
  final DateTime? createdAt;

  const UserModel({
    required this.uid,
    required this.fullName,
    required this.email,
    this.profileImage,
    required this.provider,
    required this.role,
    required this.isActive,
    this.createdAt,
  });

  factory UserModel.fromMap(String uid, Map<String, dynamic> data) {
    final roleValue = data['role'];
    final activeValue = data['isActive'];

    if (roleValue is! String || activeValue is! bool) {
      throw const FormatException('Invalid user access information.');
    }

    final timestamp = data['createdAt'];

    return UserModel(
      uid: uid,
      fullName: data['fullName'] is String ? data['fullName'] as String : '',
      email: data['email'] is String ? data['email'] as String : '',
      profileImage: data['profileImage'] is String
          ? data['profileImage'] as String
          : null,
      provider: data['provider'] is String
          ? data['provider'] as String
          : 'unknown',
      role: UserRole.fromString(roleValue),
      isActive: activeValue,
      createdAt: timestamp is Timestamp ? timestamp.toDate() : null,
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'uid': uid,
      'fullName': fullName,
      'email': email,
      'profileImage': profileImage,
      'provider': provider,
      'role': role.value,
      'isActive': isActive,
    };
  }
}
