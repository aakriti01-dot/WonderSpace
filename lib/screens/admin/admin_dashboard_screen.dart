
import 'package:flutter/material.dart';
import '../../main.dart';

class AdminDashboardScreen extends StatelessWidget {
  const AdminDashboardScreen({super.key});

  static const Color backgroundColor = Color(0xFFFAF7F2);
  static const Color teal = Color(0xFF5D8A85);
  static const Color darkGreen = Color(0xFF354B46);
  static const Color mustard = Color(0xFFD9AE54);
  static const Color terracotta = Color(0xFFBA6D4D);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: backgroundColor,
      appBar: AppBar(
        backgroundColor: backgroundColor,
        elevation: 0,
        title: const Text(
          'WonderSpace Admin',
          style: TextStyle(
            color: darkGreen,
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: darkGreen),
            tooltip: 'Log out',
            onPressed: () {
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
          ),
        ],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Welcome, Admin!',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: darkGreen,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Manage and monitor your WonderSpace platform.',
                style: TextStyle(
                  fontSize: 15,
                  color: Colors.black54,
                ),
              ),
              const SizedBox(height: 28),

              const Text(
                'Platform Overview',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: darkGreen,
                ),
              ),
              const SizedBox(height: 16),

              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 14,
                mainAxisSpacing: 14,
                childAspectRatio: 1.35,
                children: const [
                  _OverviewCard(
                    title: 'Total Users',
                    value: '--',
                    icon: Icons.people_alt_outlined,
                    color: teal,
                  ),
                  _OverviewCard(
                    title: 'Parents',
                    value: '--',
                    icon: Icons.family_restroom,
                    color: mustard,
                  ),
                  _OverviewCard(
                    title: 'Educators',
                    value: '--',
                    icon: Icons.school_outlined,
                    color: terracotta,
                  ),
                  _OverviewCard(
                    title: 'Disabled',
                    value: '--',
                    icon: Icons.block_outlined,
                    color: darkGreen,
                  ),
                ],
              ),

              const SizedBox(height: 30),
              const Text(
                'Administration',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: darkGreen,
                ),
              ),
              const SizedBox(height: 14),

              _AdminActionTile(
                icon: Icons.people_outline,
                title: 'Manage Users',
                subtitle: 'View and manage parent and educator accounts',
                onTap: () => _showComingSoon(context),
              ),
              _AdminActionTile(
                icon: Icons.verified_user_outlined,
                title: 'Manage Roles',
                subtitle: 'Review account roles and permissions',
                onTap: () => _showComingSoon(context),
              ),
              _AdminActionTile(
                icon: Icons.admin_panel_settings_outlined,
                title: 'Account Status',
                subtitle: 'Monitor active and disabled accounts',
                onTap: () => _showComingSoon(context),
              ),
              _AdminActionTile(
                icon: Icons.analytics_outlined,
                title: 'Platform Activity',
                subtitle: 'View platform activity and statistics',
                onTap: () => _showComingSoon(context),
              ),
            ],
          ),
        ),
      ),
    );
  }

  static void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('This feature will be connected to Firebase soon.'),
      ),
    );
  }
}

class _OverviewCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;

  const _OverviewCard({
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: color.withValues(alpha: 0.25)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: color, size: 27),
          Text(
            value,
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            title,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF354B46),
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _AdminActionTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  const _AdminActionTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 8,
        ),
        leading: Icon(icon, color: const Color(0xFF5D8A85), size: 28),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            color: Color(0xFF354B46),
          ),
        ),
        subtitle: Text(subtitle),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
          color: Color(0xFF5D8A85),
        ),
        onTap: onTap,
      ),
    );
  }
}

