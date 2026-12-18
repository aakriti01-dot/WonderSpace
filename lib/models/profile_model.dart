class ProfileModel {
  final String uid;
  final String name;
  final String email;
  final String bio;
  final String? photoUrl;

  const ProfileModel({
    required this.uid,
    required this.name,
    required this.email,
    required this.bio,
    this.photoUrl,
  });

  factory ProfileModel.fromMap(Map<String, dynamic> data, String uid) {
    return ProfileModel(
      uid: uid,
      name: data['name'] ?? '',
      email: data['email'] ?? '',
      bio: data['bio'] ?? '',
      photoUrl: data['photoUrl'],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'email': email,
      'bio': bio,
      'photoUrl': photoUrl,
    };
  }

  ProfileModel copyWith({
    String? name,
    String? email,
    String? bio,
    String? photoUrl,
  }) {
    return ProfileModel(
      uid: uid,
      name: name ?? this.name,
      email: email ?? this.email,
      bio: bio ?? this.bio,
      photoUrl: photoUrl ?? this.photoUrl,
    );
  }
}
