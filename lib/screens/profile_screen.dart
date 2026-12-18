import 'package:material_ui/material_ui.dart';
import 'package:firebase_auth/firebase_auth.dart';
import '../constants/app_colors.dart';

import '../models/profile_model.dart';
import '../services/profile_database_service.dart';
import '../services/auth_service.dart';
import '../widgets/profile_header.dart';
import '../widgets/profile_info_card.dart';
import 'edit_profile_screen.dart';
import 'email_verification_screen.dart';

class ProfileScreen extends StatelessWidget {
  ProfileScreen({super.key});

  final ProfileDatabaseService _databaseService =
      ProfileDatabaseService();

  final AuthService _authService = AuthService();

  Future<void> _createProfile(User user) async {
    final profile = ProfileModel(
      uid: user.uid,
      name: user.displayName ?? 'WonderSpace User',
      email: user.email ?? '',
      bio: '',
    );

    await _databaseService.createProfile(profile);
  }

  Future<void> _logout(BuildContext context) async {
    try {
      await _authService.signOut();
    } catch (error) {
      if (!context.mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Logout failed: $error')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final user = _authService.currentUser;

    if (user == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('My Profile')),
        body: const Center(
          child: Text('Please log in to view your profile.'),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('My Profile'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () => _logout(context),
            icon: const Icon(Icons.logout),
            tooltip: 'Logout',
          ),
        ],
      ),
      body: StreamBuilder<ProfileModel?>(
        stream: _databaseService.watchProfile(user.uid),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text('Could not load profile: ${snapshot.error}'),
            );
          }

          final profile = snapshot.data;

          if (profile == null) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    const Icon(
                      Icons.person_add_alt_1,
                      size: 60,
                      color: AppColors.primary,
                    ),
                    const SizedBox(height: 16),
                    const Text('Your profile has not been created yet.'),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: () async {
                        try {
                          await _createProfile(user);
                        } catch (error) {
                          if (!context.mounted) return;

                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Could not create profile: $error'),
                            ),
                          );
                        }
                      },
                      child: const Text('Create My Profile'),
                    ),
                  ],
                ),
              ),
            );
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                ProfileHeader(profile: profile),
                const SizedBox(height: 24),
                const Text(
                  'Personal Information',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                ProfileInfoCard(
                  title: 'Full Name',
                  value: profile.name,
                  icon: Icons.person,
                ),
                ProfileInfoCard(
                  title: 'Email Address',
                  value: profile.email,
                  icon: Icons.email,
                ),
                ProfileInfoCard(
                  title: 'Bio',
                  value: profile.bio,
                  icon: Icons.description,
                ),
                const SizedBox(height: 16),
                StreamBuilder<User?>(
                  stream: FirebaseAuth.instance.userChanges(),
                  initialData: user,
                  builder: (context, authSnapshot) {
                    final currentUser = authSnapshot.data ?? user;
                    final isVerified = currentUser.emailVerified;

                    return Card(
                      child: ListTile(
                        leading: Icon(
                          isVerified
                              ? Icons.verified
                              : Icons.mark_email_unread_outlined,
                          color: isVerified
                              ? AppColors.primary
                              : AppColors.gold,
                        ),
                        title: const Text('Email Verification'),
                        subtitle: Text(
                          isVerified
                              ? 'Your email is verified'
                              : 'Your email is not verified',
                        ),
                      ),
                    );
                  },
                ),
                const SizedBox(height: 8),
                OutlinedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            const EmailVerificationScreen(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.mark_email_read_outlined),
                  label: const Text('Verify Email Address'),
                ),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            EditProfileScreen(profile: profile),
                      ),
                    );
                  },
                  icon: const Icon(Icons.edit),
                  label: const Text('Edit Profile'),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () => _logout(context),
                  icon: const Icon(Icons.logout),
                  label: const Text('Logout'),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}


