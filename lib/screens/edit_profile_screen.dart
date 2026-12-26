
import 'package:material_ui/material_ui.dart';

import '../constants/app_colors.dart';
import '../models/profile_model.dart';
import '../services/profile_database_service.dart';
import '../validators/profile_validator.dart';

class EditProfileScreen extends StatefulWidget {
  final ProfileModel profile;

  const EditProfileScreen({
    super.key,
    required this.profile,
  });

  @override
  State<EditProfileScreen> createState() => _EditProfileScreenState();
}

class _EditProfileScreenState extends State<EditProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _databaseService = ProfileDatabaseService();

  late final TextEditingController _nameController;
  late final TextEditingController _bioController;

  static const List<String> _avatars = [
    'assets/profile_pictures/bear.png',
    'assets/profile_pictures/rabbit.png',
    'assets/profile_pictures/fox.png',
    'assets/profile_pictures/panda.png',
    'assets/profile_pictures/cat.png',
    'assets/profile_pictures/koala.png',
  ];

  String? _selectedAvatar;
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();

    _nameController = TextEditingController(
      text: widget.profile.name,
    );

    _bioController = TextEditingController(
      text: widget.profile.bio,
    );

    if (_avatars.contains(widget.profile.photoUrl)) {
      _selectedAvatar = widget.profile.photoUrl;
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _bioController.dispose();
    super.dispose();
  }

  Future<void> _saveProfile() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() {
      _isSaving = true;
    });

    try {
      final updatedProfile = widget.profile.copyWith(
        name: _nameController.text.trim(),
        bio: _bioController.text.trim(),
        photoUrl: _selectedAvatar ?? widget.profile.photoUrl,
      );

      await _databaseService.updateProfile(updatedProfile);

      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Profile updated successfully!'),
        ),
      );

      Navigator.pop(context);
    } catch (error) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Could not update profile: $error'),
        ),
      );
    } finally {
      if (mounted) {
        setState(() {
          _isSaving = false;
        });
      }
    }
  }

  Widget _buildAvatarSelector() {
    return Column(
      children: [
        const Text(
          'Choose Your Profile Picture',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: AppColors.darkText,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Pick your favourite WonderSpace friend!',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 13,
            color: AppColors.secondaryText,
          ),
        ),
        const SizedBox(height: 20),

        Wrap(
          alignment: WrapAlignment.center,
          spacing: 18,
          runSpacing: 18,
          children: _avatars.map((avatar) {
            final isSelected = _selectedAvatar == avatar;

            return GestureDetector(
              onTap: _isSaving
                  ? null
                  : () {
                setState(() {
                  _selectedAvatar = avatar;
                });
              },
              child: Container(
                width: 100,
                padding: const EdgeInsets.all(5),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.lavender
                      : AppColors.surface,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: isSelected
                        ? AppColors.primary
                        : AppColors.border,
                    width: isSelected ? 3 : 1,
                  ),
                ),
                child: Column(
                  children: [
                    Image.asset(
                      avatar,
                      width: 78,
                      height: 78,
                      fit: BoxFit.contain,
                    ),
                    const SizedBox(height: 5),
                    Icon(
                      isSelected
                          ? Icons.check_circle
                          : Icons.circle_outlined,
                      color: isSelected
                          ? AppColors.primary
                          : AppColors.secondaryText,
                      size: 20,
                    ),
                  ],
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Profile'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              _buildAvatarSelector(),

              const SizedBox(height: 32),

              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Full name',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.person),
                ),
                validator: ProfileValidator.validateName,
              ),

              const SizedBox(height: 16),

              TextFormField(
                initialValue: widget.profile.email,
                readOnly: true,
                decoration: const InputDecoration(
                  labelText: 'Email address',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.email),
                ),
              ),

              const SizedBox(height: 16),

              TextFormField(
                controller: _bioController,
                maxLines: 3,
                maxLength: 150,
                decoration: const InputDecoration(
                  labelText: 'Bio',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.description),
                ),
                validator: ProfileValidator.validateBio,
              ),

              const SizedBox(height: 24),

              ElevatedButton(
                onPressed: _isSaving ? null : _saveProfile,
                child: _isSaving
                    ? const SizedBox(
                  height: 22,
                  width: 22,
                  child: CircularProgressIndicator(
                    strokeWidth: 2,
                  ),
                )
                    : const Text('Save Changes'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
