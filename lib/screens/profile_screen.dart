
import 'package:material_ui/material_ui.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../constants/app_colors.dart';
import '../models/profile_model.dart';
import '../services/profile_database_service.dart';
import '../services/auth_service.dart';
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

  void _editProfile(BuildContext context, ProfileModel profile) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => EditProfileScreen(profile: profile),
      ),
    );
  }

  void _verifyEmail(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const EmailVerificationScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final user = _authService.currentUser;

    if (user == null) {
      return Scaffold(
        backgroundColor: AppColors.background,
        body: const Center(
          child: Text('Please log in to view your profile.'),
        ),
      );
    }

    return Scaffold(
      backgroundColor: AppColors.background,
      body: StreamBuilder<ProfileModel?>(
        stream: _databaseService.watchProfile(user.uid),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(
                color: AppColors.primary,
              ),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Text(
                  'Could not load profile: ${snapshot.error}',
                  textAlign: TextAlign.center,
                ),
              ),
            );
          }

          final profile = snapshot.data;

          if (profile == null) {
            return _buildCreateProfile(context, user);
          }

          return StreamBuilder<User?>(
            stream: FirebaseAuth.instance.userChanges(),
            initialData: user,
            builder: (context, authSnapshot) {
              final currentUser = authSnapshot.data ?? user;

              return _buildProfileContent(
                context,
                profile,
                currentUser,
              );
            },
          );
        },
      ),
    );
  }

  Widget _buildCreateProfile(BuildContext context, User user) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
              Icons.auto_awesome,
              size: 65,
              color: AppColors.primary,
            ),
            const SizedBox(height: 18),
            const Text(
              'Your WonderSpace adventure is waiting!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
                color: AppColors.darkText,
              ),
            ),
            const SizedBox(height: 10),
            const Text(
              'Create your profile to get started.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppColors.secondaryText,
              ),
            ),
            const SizedBox(height: 22),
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

  Widget _buildProfileContent(
      BuildContext context,
      ProfileModel profile,
      User currentUser,
      ) {
    final isVerified = currentUser.emailVerified;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(18, 10, 18, 30),
        children: [
          // Top navigation
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _roundIconButton(
                icon: Icons.arrow_back_rounded,
                onPressed: () => Navigator.maybePop(context),
              ),
              const Text(
                'MY WONDERSPACE',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                  color: AppColors.primary,
                ),
              ),
              _roundIconButton(
                icon: Icons.auto_awesome_rounded,
                onPressed: () {},
              ),
            ],
          ),

          const SizedBox(height: 20),

          // Magical welcome section
          _buildWelcomeSection(profile),

          const SizedBox(height: 22),

          // Personal information
          _buildPersonalInformation(profile),

          const SizedBox(height: 16),

          // Email verification
          _buildVerificationCard(
            context,
            isVerified,
          ),

          const SizedBox(height: 18),

          // Edit profile
          _buildActionButton(
            title: 'Edit My Profile',
            subtitle: 'Update your personal information',
            icon: Icons.edit_rounded,
            background: AppColors.lavender,
            foreground: const Color(0xFF8061A5),
            onTap: () => _editProfile(context, profile),
          ),

          const SizedBox(height: 12),

          // Logout
          _buildActionButton(
            title: 'Log Out',
            subtitle: 'See you on your next adventure!',
            icon: Icons.logout_rounded,
            background: const Color(0xFFFFEBC2),
            foreground: const Color(0xFF9A7130),
            onTap: () => _logout(context),
          ),

          const SizedBox(height: 28),

          // Bottom decoration
          const Center(
            child: Column(
              children: [
                Icon(
                  Icons.auto_awesome,
                  size: 30,
                  color: AppColors.gold,
                ),
                SizedBox(height: 8),
                Text(
                  "You're doing great!",
                  style: TextStyle(
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                    fontStyle: FontStyle.italic,
                    color: AppColors.primary,
                  ),
                ),
                SizedBox(height: 6),
                Text(
                  'Dream • Explore • Learn',
                  style: TextStyle(
                    fontSize: 13,
                    color: AppColors.secondaryText,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWelcomeSection(ProfileModel profile) {
    final hasAvatar =
        profile.photoUrl != null && profile.photoUrl!.isNotEmpty;

    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          clipBehavior: Clip.none,
          children: [
            Container(
              width: 154,
              height: 154,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: AppColors.lavender,
                border: Border.all(
                  color: Colors.white,
                  width: 7,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.primary.withValues(alpha: 0.15),
                    blurRadius: 18,
                    offset: const Offset(0, 7),
                  ),
                ],
              ),
              child: Padding(
                padding: const EdgeInsets.all(7),
                child: CircleAvatar(
                  backgroundColor: AppColors.surface,
                  backgroundImage:
                  hasAvatar ? AssetImage(profile.photoUrl!) : null,
                  child: !hasAvatar
                      ? const Icon(
                    Icons.face_rounded,
                    size: 75,
                    color: AppColors.primary,
                  )
                      : null,
                ),
              ),
            ),
            const Positioned(
              top: -8,
              right: 8,
              child: Icon(
                Icons.star_rounded,
                color: AppColors.gold,
                size: 34,
              ),
            ),
            const Positioned(
              bottom: 5,
              left: -12,
              child: Icon(
                Icons.auto_awesome,
                color: AppColors.primary,
                size: 27,
              ),
            ),
          ],
        ),

        const SizedBox(height: 18),

        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 25,
            vertical: 12,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFFB17BC5),
            borderRadius: BorderRadius.circular(22),
          ),
          child: const Text(
            '✨ Hello, Little Explorer! ✨',
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Colors.white,
              fontSize: 17,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),

        const SizedBox(height: 13),

        Text(
          profile.name,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: AppColors.darkText,
          ),
        ),

        const SizedBox(height: 7),

        const Text(
          'Ready to create, explore and learn! ✨',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 14,
            color: AppColors.secondaryText,
          ),
        ),

        const SizedBox(height: 14),

        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 10,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFFB5E2D0),
            borderRadius: BorderRadius.circular(30),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.star_rounded,
                color: AppColors.gold,
                size: 23,
              ),
              SizedBox(width: 8),
              Text(
                'WonderSpace Explorer',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  color: AppColors.darkText,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildPersonalInformation(ProfileModel profile) {
    return Container(
      padding: const EdgeInsets.all(19),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(
          color: AppColors.border,
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: AppColors.darkText.withValues(alpha: 0.05),
            blurRadius: 15,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.person_rounded,
                color: AppColors.primary,
                size: 30,
              ),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'My Personal Information',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: AppColors.darkText,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          _informationRow(
            icon: Icons.workspace_premium_rounded,
            title: 'Full Name',
            value: profile.name,
            iconColor: const Color(0xFFB17BC5),
          ),

          const Divider(height: 22, color: AppColors.border),

          _informationRow(
            icon: Icons.email_rounded,
            title: 'Email Address',
            value: profile.email,
            iconColor: AppColors.primary,
          ),

          const Divider(height: 22, color: AppColors.border),

          _informationRow(
            icon: Icons.chat_bubble_rounded,
            title: 'Bio',
            value: profile.bio.trim().isEmpty
                ? 'No bio yet. Let’s add something fun! 😊'
                : profile.bio,
            iconColor: const Color(0xFFE5A18D),
          ),
        ],
      ),
    );
  }

  Widget _informationRow({
    required IconData icon,
    required String title,
    required String value,
    required Color iconColor,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 43,
          height: 43,
          decoration: BoxDecoration(
            color: iconColor.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(
            icon,
            color: iconColor,
            size: 25,
          ),
        ),
        const SizedBox(width: 13),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 13,
                  color: AppColors.secondaryText,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 15,
                  color: AppColors.darkText,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildVerificationCard(
      BuildContext context,
      bool isVerified,
      ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isVerified
            ? const Color(0xFFE2F3E8)
            : const Color(0xFFFFEFCF),
        borderRadius: BorderRadius.circular(23),
        border: Border.all(
          color: isVerified
              ? const Color(0xFFC5E6D1)
              : const Color(0xFFF2DCA9),
        ),
      ),
      child: Row(
        children: [
          Icon(
            isVerified
                ? Icons.verified_user_rounded
                : Icons.mark_email_unread_rounded,
            color: isVerified
                ? const Color(0xFF36A985)
                : const Color(0xFFC18C36),
            size: 39,
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  isVerified ? 'Email Verified ✓' : 'Email Not Verified',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                    color: AppColors.darkText,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  isVerified
                      ? 'Your email has been verified!'
                      : 'Please verify your email address.',
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.secondaryText,
                  ),
                ),
              ],
            ),
          ),
          if (!isVerified)
            IconButton(
              onPressed: () => _verifyEmail(context),
              icon: const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 18,
                color: AppColors.darkText,
              ),
              tooltip: 'Verify email',
            ),
        ],
      ),
    );
  }

  Widget _buildActionButton({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color background,
    required Color foreground,
    required VoidCallback onTap,
  }) {
    return Material(
      color: background,
      borderRadius: BorderRadius.circular(24),
      child: InkWell(
        borderRadius: BorderRadius.circular(24),
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 18,
            vertical: 17,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: Border.all(
              color: foreground.withValues(alpha: 0.12),
            ),
          ),
          child: Row(
            children: [
              Icon(
                icon,
                color: foreground,
                size: 30,
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.bold,
                        color: AppColors.darkText,
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 12,
                        color: AppColors.secondaryText,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 18,
                color: AppColors.darkText,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _roundIconButton({
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return Material(
      color: AppColors.surface,
      shape: const CircleBorder(),
      child: IconButton(
        onPressed: onPressed,
        icon: Icon(
          icon,
          color: AppColors.primary,
        ),
        tooltip: 'Navigation',
      ),
    );
  }
}
