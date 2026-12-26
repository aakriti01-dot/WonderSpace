
import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';
import '../models/profile_model.dart';

class ProfileHeader extends StatelessWidget {
  final ProfileModel profile;

  const ProfileHeader({
    super.key,
    required this.profile,
  });

  @override
  Widget build(BuildContext context) {
    final hasProfilePicture =
        profile.photoUrl != null && profile.photoUrl!.isNotEmpty;

    return Column(
      children: [
        CircleAvatar(
          radius: 50,
          backgroundColor: AppColors.lavender,
          backgroundImage: hasProfilePicture
              ? AssetImage(profile.photoUrl!)
              : null,
          child: !hasProfilePicture
              ? const Icon(
            Icons.person,
            size: 55,
            color: AppColors.primary,
          )
              : null,
        ),
        const SizedBox(height: 12),
        Text(
          profile.name,
          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppColors.darkText,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          profile.email,
          style: const TextStyle(
            fontSize: 14,
            color: AppColors.secondaryText,
          ),
        ),
      ],
    );
  }
}
