
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  // Colors
  static const Color teal = Color(0xFF5A9C93);
  static const Color darkTeal = Color(0xFF397C74);
  static const Color lightTeal = Color(0xFFEAF4F2);
  static const Color cream = Color(0xFFFAF7F4);
  static const Color darkText = Color(0xFF34312E);
  static const Color mutedText = Color(0xFF99918B);
  static const Color borderColor = Color(0xFFEAE4DF);

  final ImagePicker _imagePicker = ImagePicker();

  final TextEditingController nameController =
  TextEditingController(text: 'Your Name');
  final TextEditingController emailController =
  TextEditingController(text: 'your.email@example.com');
  final TextEditingController phoneController =
  TextEditingController(text: '');
  final TextEditingController bioController =
  TextEditingController(text: 'Tell us a little about yourself.');

  String selectedRole = 'Parent';
  File? profileImage;
  bool isEditing = false;

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    bioController.dispose();
    super.dispose();
  }

  void startEditing() {
    setState(() {
      isEditing = true;
    });
  }

  void cancelEditing() {
    setState(() {
      isEditing = false;
    });
  }

  void saveProfile() {
    setState(() {
      isEditing = false;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Profile updated successfully!'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  Future<void> pickImage(ImageSource source) async {
    try {
      final XFile? pickedFile = await _imagePicker.pickImage(
        source: source,
        imageQuality: 80,
        maxWidth: 1000,
      );

      if (pickedFile != null) {
        setState(() {
          profileImage = File(pickedFile.path);
        });
      }
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Unable to select image. Please try again.'),
        ),
      );
    }
  }

  void removeImage() {
    setState(() {
      profileImage = null;
    });
    Navigator.pop(context);
  }

  void showPhotoOptions() {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(25),
        ),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  height: 5,
                  width: 42,
                  decoration: BoxDecoration(
                    color: borderColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                const SizedBox(height: 22),
                const Text(
                  'Profile Photo',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: darkText,
                  ),
                ),
                const SizedBox(height: 20),
                _photoOption(
                  icon: Icons.camera_alt_outlined,
                  title: 'Take a photo',
                  onTap: () {
                    Navigator.pop(context);
                    pickImage(ImageSource.camera);
                  },
                ),
                _photoOption(
                  icon: Icons.photo_library_outlined,
                  title: 'Choose from gallery',
                  onTap: () {
                    Navigator.pop(context);
                    pickImage(ImageSource.gallery);
                  },
                ),
                if (profileImage != null)
                  _photoOption(
                    icon: Icons.delete_outline,
                    title: 'Remove photo',
                    onTap: removeImage,
                    iconColor: Colors.redAccent,
                  ),
                const SizedBox(height: 10),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _photoOption({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
    Color iconColor = darkTeal,
  }) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: lightTeal,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(icon, color: iconColor),
      ),
      title: Text(
        title,
        style: const TextStyle(
          color: darkText,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: const Icon(
        Icons.arrow_forward_ios_rounded,
        size: 15,
        color: mutedText,
      ),
    );
  }

  void showLogoutDialog() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          title: const Text(
            'Log Out?',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: darkText,
            ),
          ),
          content: const Text(
            'Are you sure you want to log out of your account?',
            style: TextStyle(color: mutedText),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text(
                'Cancel',
                style: TextStyle(color: mutedText),
              ),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: teal,
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              onPressed: () {
                Navigator.pop(dialogContext);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text(
                      'Connect this button to your logout service.',
                    ),
                  ),
                );
              },
              child: const Text('Log Out'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: isEditing ? buildEditProfile() : buildProfile(),
      ),
    );
  }

  // ------------------------------------------------
  // PROFILE SCREEN
  // ------------------------------------------------

  Widget buildProfile() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(22, 18, 22, 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'My Profile',
                      style: TextStyle(
                        fontSize: 27,
                        fontWeight: FontWeight.bold,
                        color: darkText,
                      ),
                    ),
                    SizedBox(height: 5),
                    Text(
                      'Manage your personal information',
                      style: TextStyle(
                        fontSize: 13,
                        color: mutedText,
                      ),
                    ),
                  ],
                ),
              ),
              _editButton(),
            ],
          ),
          const SizedBox(height: 25),
          _profileCard(),
          const SizedBox(height: 28),
          _sectionTitle('Personal Information'),
          const SizedBox(height: 13),
          _informationCard(),
          const SizedBox(height: 27),
          _sectionTitle('Account Settings'),
          const SizedBox(height: 13),
          _settingsCard(),
          const SizedBox(height: 25),
          _logoutButton(),
          const SizedBox(height: 15),
          const Center(
            child: Text(
              'WonderSpace',
              style: TextStyle(
                color: mutedText,
                fontSize: 12,
                letterSpacing: 1.2,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _editButton() {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: startEditing,
        borderRadius: BorderRadius.circular(14),
        child: Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 10,
          ),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: borderColor),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.edit_outlined,
                size: 17,
                color: darkTeal,
              ),
              SizedBox(width: 7),
              Text(
                'Edit Profile',
                style: TextStyle(
                  color: darkText,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _profileCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(23),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFFEAF4F2),
            Color(0xFFF5F8F6),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          _avatar(size: 105),
          const SizedBox(height: 16),
          Text(
            nameController.text.trim().isEmpty
                ? 'Your Name'
                : nameController.text,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: darkText,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            emailController.text,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: mutedText,
              fontSize: 13,
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 7,
            ),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Text(
              selectedRole,
              style: const TextStyle(
                color: darkTeal,
                fontSize: 12,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _avatar({double size = 85}) {
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: Colors.white,
        border: Border.all(
          color: Colors.white,
          width: 3,
        ),
      ),
      child: ClipOval(
        child: profileImage != null
            ? Image.file(
          profileImage!,
          fit: BoxFit.cover,
        )
            : Container(
          color: const Color(0xFFDCECE8),
          child: Icon(
            Icons.person_rounded,
            size: size * 0.58,
            color: darkTeal,
          ),
        ),
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        color: darkText,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _informationCard() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 17,
        vertical: 5,
      ),
      decoration: _cardDecoration(),
      child: Column(
        children: [
          _infoRow(
            icon: Icons.person_outline_rounded,
            title: 'Full Name',
            value: nameController.text,
          ),
          _cardDivider(),
          _infoRow(
            icon: Icons.email_outlined,
            title: 'Email Address',
            value: emailController.text,
          ),
          _cardDivider(),
          _infoRow(
            icon: Icons.phone_outlined,
            title: 'Phone Number',
            value: phoneController.text.isEmpty
                ? 'Not added'
                : phoneController.text,
          ),
          _cardDivider(),
          _infoRow(
            icon: Icons.info_outline_rounded,
            title: 'About Me',
            value: bioController.text,
          ),
        ],
      ),
    );
  }

  Widget _infoRow({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: lightTeal,
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              size: 19,
              color: darkTeal,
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
                    color: mutedText,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  value.isEmpty ? 'Not added' : value,
                  style: const TextStyle(
                    color: darkText,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _cardDivider() {
    return const Divider(
      height: 1,
      color: borderColor,
      indent: 52,
    );
  }

  Widget _settingsCard() {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 5,
      ),
      decoration: _cardDecoration(),
      child: Column(
        children: [
          _settingRow(
            icon: Icons.verified_user_outlined,
            title: 'Email Verification',
            subtitle: 'Manage your email verification',
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Connect email verification here.'),
                ),
              );
            },
          ),
          _cardDivider(),
          _settingRow(
            icon: Icons.lock_outline_rounded,
            title: 'Privacy & Security',
            subtitle: 'Manage your account privacy',
            onTap: () {},
          ),
          _cardDivider(),
          _settingRow(
            icon: Icons.help_outline_rounded,
            title: 'Help & Support',
            subtitle: 'Get help with WonderSpace',
            onTap: () {},
          ),
        ],
      ),
    );
  }

  Widget _settingRow({
    required IconData icon,
    required String title,
    required String subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(vertical: 5),
      onTap: onTap,
      leading: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: lightTeal,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Icon(
          icon,
          color: darkTeal,
          size: 20,
        ),
      ),
      title: Text(
        title,
        style: const TextStyle(
          color: darkText,
          fontSize: 14,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Padding(
        padding: const EdgeInsets.only(top: 4),
        child: Text(
          subtitle,
          style: const TextStyle(
            color: mutedText,
            fontSize: 11,
          ),
        ),
      ),
      trailing: const Icon(
        Icons.chevron_right_rounded,
        color: mutedText,
      ),
    );
  }

  Widget _logoutButton() {
    return SizedBox(
      width: double.infinity,
      height: 53,
      child: ElevatedButton.icon(
        onPressed: showLogoutDialog,
        icon: const Icon(Icons.logout_rounded, size: 19),
        label: const Text(
          'Log Out',
          style: TextStyle(
            fontWeight: FontWeight.w600,
            fontSize: 15,
          ),
        ),
        style: ElevatedButton.styleFrom(
          backgroundColor: teal,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
      ),
    );
  }

  // ------------------------------------------------
  // EDIT PROFILE SCREEN
  // ------------------------------------------------

  Widget buildEditProfile() {
    return Column(
      children: [
        _editAppBar(),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(22, 15, 22, 25),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Your details',
                  style: TextStyle(
                    color: darkText,
                    fontSize: 25,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 7),
                const Text(
                  'Keep your profile information up to date.',
                  style: TextStyle(
                    color: mutedText,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 27),
                _editPhotoSection(),
                const SizedBox(height: 30),
                _formLabel('Personal Information'),
                const SizedBox(height: 15),
                _inputField(
                  label: 'Full Name',
                  hint: 'Enter your full name',
                  controller: nameController,
                  icon: Icons.person_outline_rounded,
                ),
                const SizedBox(height: 17),
                _inputField(
                  label: 'Email Address',
                  hint: 'Enter your email address',
                  controller: emailController,
                  icon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                ),
                const SizedBox(height: 17),
                _inputField(
                  label: 'Phone Number',
                  hint: 'Enter your phone number',
                  controller: phoneController,
                  icon: Icons.phone_outlined,
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: 27),
                _formLabel('About You'),
                const SizedBox(height: 15),
                _inputField(
                  label: 'Short Bio',
                  hint: 'Write something about yourself...',
                  controller: bioController,
                  icon: Icons.edit_note_rounded,
                  maxLines: 4,
                ),
                const SizedBox(height: 25),
                _formLabel('Account Type'),
                const SizedBox(height: 13),
                _roleDropdown(),
                const SizedBox(height: 32),
                _saveButton(),
                const SizedBox(height: 13),
                _cancelButton(),
                const SizedBox(height: 15),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _editAppBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 12, 22, 10),
      child: Row(
        children: [
          Material(
            color: Colors.white,
            borderRadius: BorderRadius.circular(13),
            child: InkWell(
              onTap: cancelEditing,
              borderRadius: BorderRadius.circular(13),
              child: const Padding(
                padding: EdgeInsets.all(11),
                child: Icon(
                  Icons.arrow_back_rounded,
                  color: darkText,
                  size: 21,
                ),
              ),
            ),
          ),
          const SizedBox(width: 15),
          const Text(
            'Edit Profile',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: darkText,
            ),
          ),
        ],
      ),
    );
  }

  Widget _editPhotoSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 23),
      decoration: _cardDecoration(),
      child: Column(
        children: [
          Stack(
            clipBehavior: Clip.none,
            children: [
              _avatar(size: 105),
              Positioned(
                right: -3,
                bottom: 0,
                child: GestureDetector(
                  onTap: showPhotoOptions,
                  child: Container(
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      color: teal,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: Colors.white,
                        width: 3,
                      ),
                    ),
                    child: const Icon(
                      Icons.camera_alt_rounded,
                      size: 17,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          const Text(
            'Your Profile Photo',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: darkText,
            ),
          ),
          const SizedBox(height: 5),
          const Text(
            'Add a photo so people can recognize you.',
            style: TextStyle(
              color: mutedText,
              fontSize: 12,
            ),
          ),
          const SizedBox(height: 12),
          TextButton.icon(
            onPressed: showPhotoOptions,
            icon: const Icon(
              Icons.camera_alt_outlined,
              size: 17,
            ),
            label: const Text('Change Photo'),
            style: TextButton.styleFrom(
              foregroundColor: darkTeal,
            ),
          ),
        ],
      ),
    );
  }

  Widget _formLabel(String label) {
    return Text(
      label,
      style: const TextStyle(
        color: darkText,
        fontSize: 17,
        fontWeight: FontWeight.bold,
      ),
    );
  }

  Widget _inputField({
    required String label,
    required String hint,
    required TextEditingController controller,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: darkText,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 9),
        TextField(
          controller: controller,
          keyboardType: keyboardType,
          maxLines: maxLines,
          style: const TextStyle(
            fontSize: 14,
            color: darkText,
          ),
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: const TextStyle(
              color: Color(0xFFB5ADA7),
              fontSize: 13,
            ),
            prefixIcon: Padding(
              padding: const EdgeInsets.only(
                bottom: 0,
              ),
              child: Icon(
                icon,
                color: mutedText,
                size: 20,
              ),
            ),
            alignLabelWithHint: true,
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              horizontal: 15,
              vertical: 16,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: borderColor),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(color: borderColor),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(14),
              borderSide: const BorderSide(
                color: teal,
                width: 1.5,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _roleDropdown() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: borderColor),
      ),
      child: DropdownButtonFormField<String>(
        initialValue: selectedRole,
        decoration: const InputDecoration(
          border: InputBorder.none,
          prefixIcon: Icon(
            Icons.account_circle_outlined,
            color: mutedText,
            size: 20,
          ),
        ),
        icon: const Icon(
          Icons.keyboard_arrow_down_rounded,
          color: mutedText,
        ),
        items: const [
          DropdownMenuItem(
            value: 'Parent',
            child: Text('Parent'),
          ),
          DropdownMenuItem(
            value: 'Teacher',
            child: Text('Teacher'),
          ),
          DropdownMenuItem(
            value: 'Admin',
            child: Text('Admin'),
          ),
        ],
        onChanged: (value) {
          if (value != null) {
            setState(() {
              selectedRole = value;
            });
          }
        },
      ),
    );
  }

  Widget _saveButton() {
    return SizedBox(
      width: double.infinity,
      height: 53,
      child: ElevatedButton(
        onPressed: saveProfile,
        style: ElevatedButton.styleFrom(
          backgroundColor: teal,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: const Text(
          'Save Changes',
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  Widget _cancelButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: OutlinedButton(
        onPressed: cancelEditing,
        style: OutlinedButton.styleFrom(
          foregroundColor: darkText,
          side: const BorderSide(color: borderColor),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
        ),
        child: const Text(
          'Cancel',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  BoxDecoration _cardDecoration() {
    return BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: borderColor.withValues(alpha: 0.7)),
    );
  }
}

