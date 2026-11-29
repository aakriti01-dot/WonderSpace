class EmailValidator {
  static bool isValid(String email) {
    final pattern = RegExp(
      r'^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$',
    );

    return pattern.hasMatch(email.trim());
  }

  static String? validate(String? email) {
    if (email == null || email.trim().isEmpty) {
      return 'Email is required';
    }

    if (!isValid(email)) {
      return 'Please enter a valid email address';
    }

    return null;
  }
}
