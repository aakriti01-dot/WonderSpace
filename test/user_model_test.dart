import 'package:flutter_test/flutter_test.dart';
import 'package:wonderspace/models/user_model.dart';
import 'package:wonderspace/models/user_role.dart';

void main() {
  group('UserModel Tests', () {
    final user = UserModel(
      uid: 'test-uid-123',
      fullName: 'Test User',
      email: 'test@example.com',
      provider: 'password',
      role: UserRole.parent,
      isActive: true,
    );

    test('Creates a user with correct information', () {
      expect(user.uid, 'test-uid-123');
      expect(user.fullName, 'Test User');
      expect(user.email, 'test@example.com');
      expect(user.provider, 'password');
      expect(user.role, UserRole.parent);
      expect(user.isActive, true);
    });

    test('Converts user information into a map', () {
      final map = user.toMap();

      expect(map['uid'], 'test-uid-123');
      expect(map['fullName'], 'Test User');
      expect(map['email'], 'test@example.com');
      expect(map['provider'], 'password');
      expect(map['role'], 'parent');
      expect(map['isActive'], true);
    });

    test('Restores a user from a Firestore-style map', () {
      final restoredUser = UserModel.fromMap(
        'test-uid-123',
        {
          'fullName': 'Test User',
          'email': 'test@example.com',
          'provider': 'password',
          'role': 'parent',
          'isActive': true,
        },
      );

      expect(restoredUser.uid, 'test-uid-123');
      expect(restoredUser.fullName, 'Test User');
      expect(restoredUser.email, 'test@example.com');
      expect(restoredUser.role, UserRole.parent);
      expect(restoredUser.isActive, true);
    });

    test('Rejects invalid role or account status data', () {
      expect(
            () => UserModel.fromMap('test-uid', {
          'role': 'unknown',
          'isActive': true,
        }),
        throwsArgumentError,
      );

      expect(
            () => UserModel.fromMap('test-uid', {
          'role': 'parent',
          'isActive': 'yes',
        }),
        throwsFormatException,
      );
    });
  });

  group('UserRole Tests', () {
    test('Supports all user roles', () {
      expect(UserRole.parent.value, 'parent');
      expect(UserRole.educator.value, 'educator');
      expect(UserRole.admin.value, 'admin');
    });

    test('Provides readable role names', () {
      expect(UserRole.parent.displayName, 'Parent');
      expect(UserRole.educator.displayName, 'Educator');
      expect(UserRole.admin.displayName, 'Administrator');
    });
  });
}