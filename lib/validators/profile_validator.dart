import 'email_validator.dart';

class ProfileValidator {
  static String? validateName(String? name) {
    if (name == null || name.trim().isEmpty) {
      return 'Name is required';
    }

    if (name.trim().length < 2) {
      return 'Name must contain at least 2 characters';
    }

    return null;
  }

  static String? validateEmail(String? email) {
    return EmailValidator.validate(email);
  }

  static String? validateBio(String? bio) {
    if (bio != null && bio.trim().length > 150) {
      return 'Bio cannot exceed 150 characters';
    }

    return null;
  }
}
