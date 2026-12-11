
enum UserRole {
  parent,
  educator,
  admin;

  String get value => name;

  static UserRole fromString(String? role) {
    switch (role?.toLowerCase().trim()) {
      case 'parent':
        return UserRole.parent;
      case 'educator':
        return UserRole.educator;
      case 'admin':
        return UserRole.admin;
      default:
        throw ArgumentError('Invalid or missing user role');
    }
  }

  String get displayName {
    switch (this) {
      case UserRole.parent:
        return 'Parent';
      case UserRole.educator:
        return 'Educator';
      case UserRole.admin:
        return 'Administrator';
    }
  }
}

