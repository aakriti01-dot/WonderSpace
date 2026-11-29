import 'package:flutter_test/flutter_test.dart';
import 'package:wonder_space/models/profile_model.dart';
import 'package:wonder_space/validators/email_validator.dart';
import 'package:wonder_space/validators/profile_validator.dart';

void main() {
  group('ProfileModel Tests', () {
    test('Creates a profile correctly', () {
      const profile = ProfileModel(
        uid: 'user123',
        name: 'Chayanga',
        email: 'test@example.com',
        bio: 'Hello WonderSpace',
      );

      expect(profile.uid, 'user123');
      expect(profile.name, 'Chayanga');
      expect(profile.email, 'test@example.com');
      expect(profile.bio, 'Hello WonderSpace');
    });

    test('Converts profile to a map', () {
      const profile = ProfileModel(
        uid: 'user123',
        name: 'Chayanga',
        email: 'test@example.com',
        bio: 'Hello',
      );

      final data = profile.toMap();

      expect(data['name'], 'Chayanga');
      expect(data['email'], 'test@example.com');
      expect(data['bio'], 'Hello');
    });

    test('Creates profile from a map', () {
      final profile = ProfileModel.fromMap({
        'name': 'Chayanga',
        'email': 'test@example.com',
        'bio': 'Hello',
      }, 'user123');

      expect(profile.uid, 'user123');
      expect(profile.name, 'Chayanga');
      expect(profile.email, 'test@example.com');
    });

    test('Updates profile using copyWith', () {
      const profile = ProfileModel(
        uid: 'user123',
        name: 'Old Name',
        email: 'test@example.com',
        bio: 'Old bio',
      );

      final updated = profile.copyWith(
        name: 'New Name',
        bio: 'New bio',
      );

      expect(updated.name, 'New Name');
      expect(updated.bio, 'New bio');
      expect(updated.email, 'test@example.com');
      expect(updated.uid, 'user123');
    });
  });

  group('EmailValidator Tests', () {
    test('Accepts a valid email', () {
      expect(EmailValidator.isValid('test@example.com'), isTrue);
    });

    test('Rejects an invalid email', () {
      expect(EmailValidator.isValid('invalid-email'), isFalse);
    });

    test('Rejects an empty email', () {
      expect(EmailValidator.validate(''), 'Email is required');
    });

    test('Accepts email with surrounding spaces', () {
      expect(EmailValidator.isValid(' test@example.com '), isTrue);
    });
  });

  group('ProfileValidator Tests', () {
    test('Rejects an empty name', () {
      expect(ProfileValidator.validateName(''), 'Name is required');
    });

    test('Rejects a name shorter than two characters', () {
      expect(
        ProfileValidator.validateName('A'),
        'Name must contain at least 2 characters',
      );
    });

    test('Accepts a valid name', () {
      expect(ProfileValidator.validateName('Chayanga'), isNull);
    });

    test('Rejects an invalid email', () {
      expect(
        ProfileValidator.validateEmail('wrong-email'),
        'Please enter a valid email address',
      );
    });

    test('Accepts a valid email', () {
      expect(ProfileValidator.validateEmail('test@example.com'), isNull);
    });

    test('Rejects a bio longer than 150 characters', () {
      expect(
        ProfileValidator.validateBio('A' * 151),
        'Bio cannot exceed 150 characters',
      );
    });

    test('Accepts a bio within 150 characters', () {
      expect(ProfileValidator.validateBio('Hello WonderSpace'), isNull);
    });
  });
}
