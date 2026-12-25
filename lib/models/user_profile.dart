class UserProfile {
  const UserProfile({required this.role, required this.isActive});

  factory UserProfile.fromRecord(Map<String, Object?> record) => UserProfile(
    role: record['role'] == 'admin' ? 'admin' : 'parent',
    isActive: record['isActive'] == true,
  );

  final String role;
  final bool isActive;

  bool get canManageActivities => isActive && role == 'admin';
}
