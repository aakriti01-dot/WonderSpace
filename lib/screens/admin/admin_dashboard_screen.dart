
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../login_screen.dart';
import '../../features/activities/activity_library.dart';
import 'content_management/admin_content_screen.dart';

const Color cream = Color(0xFFFAF7F1);
const Color green = Color(0xFF354B46);
const Color teal = Color(0xFF5D8A85);
const Color sage = Color(0xFF8EA88E);
const Color mustard = Color(0xFFD9AE54);
const Color terracotta = Color(0xFFBA6D4D);

TextStyle heading(double size) => GoogleFonts.fredoka(
  fontSize: size,
  fontWeight: FontWeight.w600,
  color: green,
);

TextStyle body({
  double size = 13,
  Color color = green,
  FontWeight weight = FontWeight.w600,
}) =>
    GoogleFonts.nunito(
      fontSize: size,
      color: color,
      fontWeight: weight,
    );

class AdminDashboardScreen extends StatefulWidget {
  const AdminDashboardScreen({super.key});

  @override
  State<AdminDashboardScreen> createState() =>
      _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  int selectedIndex = 0;

  Future<void> logout() async {
    await FirebaseAuth.instance.signOut();

    if (!mounted) return;

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(
        builder: (_) => const LoginScreen(),
      ),
          (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      const AdminOverview(),
      const AdminUsersPage(),
      const AdminActivitiesPage(),
      AdminSettingsPage(onLogout: logout),
    ];

    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        backgroundColor: cream,
        elevation: 0,
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: 20,
        title: Row(
          children: [
            Container(
              height: 42,
              width: 42,
              decoration: BoxDecoration(
                color: const Color(0xFFE4EDE2),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(
                Icons.auto_awesome_rounded,
                color: teal,
                size: 24,
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('WonderSpace', style: heading(21)),
                Text(
                  'ADMIN WORKSPACE',
                  style: body(
                    size: 9,
                    color: teal,
                    weight: FontWeight.w900,
                  ).copyWith(letterSpacing: 1.5),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () => setState(() {}),
            icon: const Icon(Icons.refresh_rounded, color: green),
            tooltip: 'Refresh',
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: IndexedStack(
        index: selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: green.withValues(alpha: 0.07),
              blurRadius: 18,
              offset: const Offset(0, -5),
            ),
          ],
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(23),
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(8, 9, 8, 5),
            child: Row(
              children: [
                navItem(Icons.space_dashboard_rounded, 'Home', 0),
                navItem(Icons.people_alt_rounded, 'Users', 1),
                navItem(Icons.auto_stories_rounded, 'Activities', 2),
                navItem(Icons.settings_rounded, 'Settings', 3),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget navItem(IconData icon, String label, int index) {
    final selected = selectedIndex == index;

    return Expanded(
      child: InkWell(
        onTap: () => setState(() => selectedIndex = index),
        borderRadius: BorderRadius.circular(16),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(vertical: 7),
          decoration: BoxDecoration(
            color: selected
                ? const Color(0xFFE7EFE8)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: selected ? teal : Colors.black38,
                size: 22,
              ),
              const SizedBox(height: 3),
              Text(
                label,
                style: body(
                  size: 10,
                  color: selected ? green : Colors.black45,
                  weight: selected ? FontWeight.w900 : FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ------------------------------------------------------------
// OVERVIEW
// ------------------------------------------------------------

class AdminOverview extends StatelessWidget {
  const AdminOverview({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestore.instance.collection('users').snapshots(),
      builder: (context, userSnapshot) {
        return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
          stream: FirebaseFirestore.instance
              .collection('activities')
              .snapshots(),
          builder: (context, activitySnapshot) {
            final users = userSnapshot.data?.docs ?? [];
            final activities = activitySnapshot.data?.docs ?? [];

            final parents = users
                .where((u) => u.data()['role'] == 'parent')
                .length;
            final educators = users
                .where((u) => u.data()['role'] == 'educator')
                .length;
            final admins = users
                .where((u) => u.data()['role'] == 'admin')
                .length;
            final published = activities
                .where((a) => a.data()['isPublished'] == true)
                .length;

            return ListView(
              physics: const BouncingScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
              children: [
                WelcomeBanner(
                  userName: FirebaseAuth.instance.currentUser?.displayName,
                ),
                const SizedBox(height: 25),
                const SectionHeading(
                  title: 'Your platform at a glance',
                  subtitle: 'A little overview of your learning world',
                ),
                const SizedBox(height: 14),
                if (userSnapshot.hasError || activitySnapshot.hasError)
                  const DataNotice(
                    message:
                    'Dashboard data could not be loaded. Check your Firestore permissions.',
                  )
                else if (!userSnapshot.hasData ||
                    !activitySnapshot.hasData)
                  const SizedBox(
                    height: 160,
                    child: Center(
                      child: CircularProgressIndicator(color: teal),
                    ),
                  )
                else ...[
                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.55,
                      children: [
                        MetricCard(
                          title: 'Total users',
                          value: users.length.toString(),
                          icon: Icons.people_alt_rounded,
                          color: const Color(0xFFE2EEEA),
                          accent: teal,
                        ),
                        MetricCard(
                          title: 'Parents',
                          value: parents.toString(),
                          icon: Icons.family_restroom_rounded,
                          color: const Color(0xFFF7EBCF),
                          accent: mustard,
                        ),
                        MetricCard(
                          title: 'Educators',
                          value: educators.toString(),
                          icon: Icons.school_rounded,
                          color: const Color(0xFFF2E2D9),
                          accent: terracotta,
                        ),
                        MetricCard(
                          title: 'Published',
                          value: published.toString(),
                          icon: Icons.auto_stories_rounded,
                          color: const Color(0xFFE8EBDD),
                          accent: sage,
                        ),
                      ],
                    ),
                    const SizedBox(height: 13),
                    RoleSummary(
                      parents: parents,
                      educators: educators,
                      admins: admins,
                      total: users.length,
                    ),
                  ],
                const SizedBox(height: 28),
                const SectionHeading(
                  title: 'Explore WonderSpace',
                  subtitle: 'Your little learners’ favourite corners',
                ),
                const SizedBox(height: 14),
                ActivityCategoryCard(
                  title: 'Story World',
                  subtitle: 'Stories full of imagination',
                  image: 'assets/activity_cards/story-world.webp',
                  color: const Color(0xFFF1E3D9),
                  onTap: () => openActivities(context),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: SmallCategoryCard(
                        title: 'Creative Corner',
                        subtitle: 'Make something lovely',
                        image:
                        'assets/activity_cards/creative-corner.webp',
                        color: const Color(0xFFE6EBDD),
                        onTap: () => openActivities(context),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: SmallCategoryCard(
                        title: 'Play Zone',
                        subtitle: 'Move, play and learn',
                        image: 'assets/activity_cards/play-zone.webp',
                        color: const Color(0xFFF6EACD),
                        onTap: () => openActivities(context),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 27),
                const SectionHeading(
                  title: 'Recently added',
                  subtitle: 'Your latest activities in the library',
                ),
                const SizedBox(height: 12),
                RecentActivities(
                  activities: activities,
                  loading: activitySnapshot.connectionState ==
                      ConnectionState.waiting,
                ),
                const SizedBox(height: 25),
                const FooterNote(),
              ],
            );
          },
        );
      },
    );
  }

  void openActivities(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => const AdminContentScreen(),
      ),
    );
  }
}

// ------------------------------------------------------------
// WELCOME BANNER
// ------------------------------------------------------------

class WelcomeBanner extends StatelessWidget {
  final String? userName;

  const WelcomeBanner({super.key, this.userName});

  @override
  Widget build(BuildContext context) {
    final name = userName?.trim().isNotEmpty == true
        ? userName!.trim().split(' ').first
        : 'Admin';

    return Container(
      height: 218,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        color: const Color(0xFFE4EDE2),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -15,
            bottom: 0,
            top: 0,
            width: 190,
            child: Image.asset(
              'assets/images/wonderspace_signup_kids.png',
              fit: BoxFit.cover,
              errorBuilder: (_, error, stack) =>
              const SizedBox.shrink(),
            ),
          ),
          Positioned(
            left: 0,
            top: 0,
            bottom: 0,
            width: 225,
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFFE4EDE2),
                    const Color(0xFFE4EDE2).withValues(alpha: 0.96),
                    const Color(0xFFE4EDE2).withValues(alpha: 0),
                  ],
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(19, 19, 12, 16),
            child: SizedBox(
              width: 220,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 5,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.8),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: Text(
                      '✦ ADMIN WORKSPACE',
                      style: body(
                        size: 9,
                        color: teal,
                        weight: FontWeight.w900,
                      ).copyWith(letterSpacing: 1),
                    ),
                  ),
                  const SizedBox(height: 13),
                  Text(
                    'Hello, $name!',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: heading(29),
                  ),
                  Text(
                    'Let’s make learning magical.',
                    style: body(size: 12),
                  ),
                  const Spacer(),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 8,
                    ),
                    decoration: BoxDecoration(
                      color: green,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      'Explore your dashboard  →',
                      style: body(
                        size: 10,
                        color: Colors.white,
                        weight: FontWeight.w900,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

// ------------------------------------------------------------
// STATISTICS
// ------------------------------------------------------------

class MetricCard extends StatelessWidget {
  final String title;
  final String value;
  final IconData icon;
  final Color color;
  final Color accent;

  const MetricCard({
    super.key,
    required this.title,
    required this.value,
    required this.icon,
    required this.color,
    required this.accent,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(21),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Icon(icon, color: accent, size: 24),
              Icon(
                Icons.north_east_rounded,
                color: accent.withValues(alpha: 0.6),
                size: 16,
              ),
            ],
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(value, style: heading(27)),
              Text(
                title,
                style: body(size: 11, weight: FontWeight.w900),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class RoleSummary extends StatelessWidget {
  final int parents;
  final int educators;
  final int admins;
  final int total;

  const RoleSummary({
    super.key,
    required this.parents,
    required this.educators,
    required this.admins,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Community breakdown', style: heading(17)),
          const SizedBox(height: 13),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: SizedBox(
              height: 10,
              child: LayoutBuilder(
                builder: (context, constraints) {
                  if (total == 0) {
                    return Container(color: Colors.black12);
                  }

                  final width = constraints.maxWidth;
                  return Row(
                    children: [
                      Container(
                        width: width * parents / total,
                        color: teal,
                      ),
                      Container(
                        width: width * educators / total,
                        color: mustard,
                      ),
                      Container(
                        width: width * admins / total,
                        color: terracotta,
                      ),
                    ],
                  );
                },
              ),
            ),
          ),
          const SizedBox(height: 13),
          Wrap(
            spacing: 16,
            runSpacing: 8,
            children: [
              LegendDot(label: 'Parents ($parents)', color: teal),
              LegendDot(label: 'Educators ($educators)', color: mustard),
              LegendDot(label: 'Admins ($admins)', color: terracotta),
            ],
          ),
          if (total == 0)
            Padding(
              padding: const EdgeInsets.only(top: 10),
              child: Text(
                'No user accounts have been found yet.',
                style: body(size: 11, color: Colors.black54),
              ),
            ),
        ],
      ),
    );
  }
}

class LegendDot extends StatelessWidget {
  final String label;
  final Color color;

  const LegendDot({
    super.key,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 8,
          width: 8,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(width: 6),
        Text(label, style: body(size: 10, color: Colors.black54)),
      ],
    );
  }
}

// ------------------------------------------------------------
// ACTIVITY CATEGORY CARDS
// ------------------------------------------------------------

class ActivityCategoryCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String image;
  final Color color;
  final VoidCallback onTap;

  const ActivityCategoryCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.image,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(21),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: SizedBox(
          height: 145,
          child: Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(17, 15, 5, 15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(title, style: heading(21)),
                      const SizedBox(height: 5),
                      Text(subtitle, style: body(size: 11)),
                      const SizedBox(height: 12),
                      Text(
                        'EXPLORE  →',
                        style: body(
                          size: 9,
                          color: teal,
                          weight: FontWeight.w900,
                        ).copyWith(letterSpacing: 1),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                width: 155,
                height: double.infinity,
                child: Image.asset(
                  image,
                  fit: BoxFit.cover,
                  errorBuilder: (_, error, stack) => const Icon(
                    Icons.auto_stories_rounded,
                    size: 45,
                    color: green,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SmallCategoryCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String image;
  final Color color;
  final VoidCallback onTap;

  const SmallCategoryCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.image,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(20),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 105,
              width: double.infinity,
              child: Image.asset(
                image,
                fit: BoxFit.cover,
                errorBuilder: (_, error, stack) => const Icon(
                  Icons.palette_rounded,
                  size: 40,
                  color: green,
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(11, 10, 8, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: heading(15),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    maxLines: 2,
                    style: body(size: 10, color: Colors.black54),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ------------------------------------------------------------
// RECENT ACTIVITIES
// ------------------------------------------------------------

class RecentActivities extends StatelessWidget {
  final List<QueryDocumentSnapshot<Map<String, dynamic>>> activities;
  final bool loading;

  const RecentActivities({
    super.key,
    required this.activities,
    required this.loading,
  });

  @override
  Widget build(BuildContext context) {
    if (loading && activities.isEmpty) {
      return const Center(
        child: CircularProgressIndicator(color: teal),
      );
    }

    if (activities.isEmpty) {
      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(19),
        ),
        child: Row(
          children: [
            const Icon(
              Icons.auto_stories_rounded,
              size: 35,
              color: teal,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Your library is waiting', style: heading(16)),
                  Text(
                    'Add your first activity to see it here.',
                    style: body(size: 11, color: Colors.black54),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }

    final recent = activities.take(3).toList();

    return Column(
      children: recent.map((doc) {
        final data = doc.data();
        final title = data['title']?.toString() ?? 'Untitled activity';
        final category = data['category']?.toString() ?? 'Activity';
        final isPublished = data['isPublished'] == true;

        return Container(
          margin: const EdgeInsets.only(bottom: 9),
          padding: const EdgeInsets.all(13),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(17),
          ),
          child: Row(
            children: [
              Container(
                height: 42,
                width: 42,
                decoration: BoxDecoration(
                  color: const Color(0xFFE7EFE8),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: const Icon(
                  Icons.auto_stories_rounded,
                  color: teal,
                ),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: body(size: 13, weight: FontWeight.w900),
                    ),
                    Text(
                      category,
                      style: body(size: 10, color: Colors.black54),
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 9,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: isPublished
                      ? const Color(0xFFE4EFE5)
                      : const Color(0xFFF7EBCF),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  isPublished ? 'Published' : 'Draft',
                  style: body(
                    size: 9,
                    color: isPublished ? teal : const Color(0xFF9A762A),
                    weight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }
}

// ------------------------------------------------------------
// USERS PAGE
// ------------------------------------------------------------

class AdminUsersPage extends StatefulWidget {
  const AdminUsersPage({super.key});

  @override
  State<AdminUsersPage> createState() => _AdminUsersPageState();
}

class _AdminUsersPageState extends State<AdminUsersPage> {
  final TextEditingController searchController = TextEditingController();
  String query = '';

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 25),
      children: [
        Text('Your community', style: heading(27)),
        const SizedBox(height: 5),
        Text(
          'View the people who make WonderSpace special.',
          style: body(size: 12, color: Colors.black54),
        ),
        const SizedBox(height: 18),
        TextField(
          controller: searchController,
          onChanged: (value) {
            setState(() => query = value.trim().toLowerCase());
          },
          decoration: InputDecoration(
            hintText: 'Search by name or email',
            hintStyle: body(color: Colors.black38),
            prefixIcon: const Icon(Icons.search_rounded, color: teal),
            filled: true,
            fillColor: Colors.white,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        const SizedBox(height: 17),
        StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
          stream: FirebaseFirestore.instance.collection('users').snapshots(),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return const DataNotice(
                message:
                'Unable to load users. Check your Firestore permissions.',
              );
            }

            if (!snapshot.hasData) {
              return const Center(
                child: Padding(
                  padding: EdgeInsets.all(30),
                  child: CircularProgressIndicator(color: teal),
                ),
              );
            }

            final users = snapshot.data!.docs.where((doc) {
              final data = doc.data();
              final name =
              (data['fullName'] ?? '').toString().toLowerCase();
              final email =
              (data['email'] ?? '').toString().toLowerCase();

              return name.contains(query) || email.contains(query);
            }).toList();

            if (users.isEmpty) {
              return Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.person_search_rounded,
                      size: 42,
                      color: teal,
                    ),
                    const SizedBox(height: 9),
                    Text('No users found', style: heading(18)),
                    Text(
                      'Try another name or email address.',
                      style: body(size: 11, color: Colors.black54),
                    ),
                  ],
                ),
              );
            }

            return Column(
              children: users.map((doc) {
                final data = doc.data();
                final name =
                data['fullName']?.toString().trim().isNotEmpty == true
                    ? data['fullName'].toString()
                    : 'Unnamed user';
                final email = data['email']?.toString() ?? '';
                final role = data['role']?.toString() ?? 'unknown';
                final active = data['isActive'] == true;
                final image = data['profileImage'];

                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(13),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Row(
                    children: [
                      CircleAvatar(
                        radius: 23,
                        backgroundColor: const Color(0xFFE4EDE2),
                        backgroundImage: image is String && image.isNotEmpty
                            ? NetworkImage(image)
                            : null,
                        child: image is String && image.isNotEmpty
                            ? null
                            : const Icon(
                          Icons.person_rounded,
                          color: teal,
                        ),
                      ),
                      const SizedBox(width: 11),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: body(size: 13, weight: FontWeight.w900),
                            ),
                            Text(
                              email,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: body(size: 10, color: Colors.black54),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              role.toUpperCase(),
                              style: body(
                                size: 9,
                                color: teal,
                                weight: FontWeight.w900,
                              ).copyWith(letterSpacing: 0.8),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 8,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: active
                              ? const Color(0xFFE4EFE5)
                              : const Color(0xFFF5E2DC),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          active ? 'Active' : 'Inactive',
                          style: body(
                            size: 9,
                            color: active ? teal : terracotta,
                            weight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            );
          },
        ),
      ],
    );
  }
}

// ------------------------------------------------------------
// ACTIVITIES TAB
// ------------------------------------------------------------


class AdminActivitiesPage extends StatelessWidget {
  const AdminActivitiesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 25),
      children: [
        Text('Activity library', style: heading(27)),
        const SizedBox(height: 5),
        Text(
          'Manage the stories, games and creative activities.',
          style: body(size: 12, color: Colors.black54),
        ),
        const SizedBox(height: 22),

        // Main content management card
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: const Color(0xFFE4EDE2),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.auto_stories_rounded,
                color: teal,
                size: 36,
              ),
              const SizedBox(height: 12),
              Text('Make learning magical', style: heading(22)),
              const SizedBox(height: 5),
              Text(
                'Organise activities for little learners and keep your content library growing.',
                style: body(size: 12),
              ),
              const SizedBox(height: 18),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const AdminContentScreen(),
                      ),
                    );
                  },
                  icon: const Icon(Icons.edit_rounded),
                  label: const Text('Open content management'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: green,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 14),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(13),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),
        Text('Your categories', style: heading(20)),
        const SizedBox(height: 12),

        ActivityCategoryCard(
          title: 'Story World',
          subtitle: 'Stories and imagination',
          image: 'assets/activity_cards/story-world.webp',
          color: const Color(0xFFF1E3D9),
          onTap: () => openContent(context),
        ),
        const SizedBox(height: 12),

        SmallCategoryCard(
          title: 'Creative Corner',
          subtitle: 'Arts, crafts and creativity',
          image: 'assets/activity_cards/creative-corner.webp',
          color: const Color(0xFFE6EBDD),
          onTap: () => openContent(context),
        ),
        const SizedBox(height: 12),

        SmallCategoryCard(
          title: 'Play Zone',
          subtitle: 'Games and movement',
          image: 'assets/activity_cards/play-zone.webp',
          color: const Color(0xFFF6EACD),
          onTap: () => openContent(context),
        ),
      ],
    );
  }

  void openContent(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => ActivityLibraryScreen(
          showManagement: true,
          firestore: FirebaseFirestore.instance,
        ),
      ),
    );
  }
}


// ------------------------------------------------------------
// SETTINGS
// ------------------------------------------------------------

class AdminSettingsPage extends StatelessWidget {
  final VoidCallback onLogout;

  const AdminSettingsPage({
    super.key,
    required this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 14, 20, 25),
      children: [
        Text('Settings', style: heading(28)),
        const SizedBox(height: 5),
        Text(
          'Your administrator account and app options.',
          style: body(size: 12, color: Colors.black54),
        ),
        const SizedBox(height: 22),
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: const Color(0xFFE4EDE2),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Row(
            children: [
              const CircleAvatar(
                radius: 28,
                backgroundColor: teal,
                child: Icon(
                  Icons.admin_panel_settings_rounded,
                  color: Colors.white,
                  size: 28,
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Administrator', style: heading(19)),
                    Text(
                      user?.email ?? 'No email available',
                      style: body(size: 11),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 22),
        SettingsTile(
          icon: Icons.info_outline_rounded,
          title: 'About WonderSpace',
          subtitle: 'A world of learning and imagination',
          onTap: () {
            showAboutDialog(
              context: context,
              applicationName: 'WonderSpace',
              applicationVersion: '1.0.0',
              applicationLegalese:
              'Made for little minds and big imaginations.',
            );
          },
        ),
        SettingsTile(
          icon: Icons.logout_rounded,
          title: 'Log out',
          subtitle: 'Sign out of your administrator account',
          color: terracotta,
          onTap: () async {
            final confirmed = await showDialog<bool>(
              context: context,
              builder: (dialogContext) => AlertDialog(
                title: Text('Log out?', style: heading(21)),
                content: Text(
                  'Are you sure you want to sign out?',
                  style: body(),
                ),
                actions: [
                  TextButton(
                    onPressed: () => Navigator.pop(dialogContext, false),
                    child: const Text('Cancel'),
                  ),
                  TextButton(
                    onPressed: () => Navigator.pop(dialogContext, true),
                    child: const Text('Log out'),
                  ),
                ],
              ),
            );

            if (confirmed == true) {
              onLogout();
            }
          },
        ),
      ],
    );
  }
}

class SettingsTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const SettingsTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
    this.color = teal,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 11),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Container(
          height: 42,
          width: 42,
          decoration: BoxDecoration(
            color: color.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(13),
          ),
          child: Icon(icon, color: color),
        ),
        title: Text(
          title,
          style: body(size: 13, weight: FontWeight.w900),
        ),
        subtitle: Text(
          subtitle,
          style: body(size: 10, color: Colors.black54),
        ),
        trailing: const Icon(
          Icons.chevron_right_rounded,
          color: Colors.black38,
        ),
      ),
    );
  }
}

// ------------------------------------------------------------
// SHARED WIDGETS
// ------------------------------------------------------------

class SectionHeading extends StatelessWidget {
  final String title;
  final String subtitle;

  const SectionHeading({
    super.key,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: heading(21)),
        const SizedBox(height: 3),
        Text(
          subtitle,
          style: body(size: 11, color: Colors.black54),
        ),
      ],
    );
  }
}

class DataNotice extends StatelessWidget {
  final String message;

  const DataNotice({super.key, required this.message});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFF7EBCF),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline_rounded, color: green),
          const SizedBox(width: 10),
          Expanded(child: Text(message, style: body(size: 11))),
        ],
      ),
    );
  }
}

class FooterNote extends StatelessWidget {
  const FooterNote({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Icon(
          Icons.auto_awesome_rounded,
          color: mustard,
          size: 22,
        ),
        const SizedBox(height: 6),
        Text(
          'Made for little minds and big imaginations.',
          textAlign: TextAlign.center,
          style: body(size: 10, color: Colors.black54),
        ),
        const SizedBox(height: 4),
        Text(
          'WONDERSPACE • ADMIN',
          style: body(
            size: 9,
            color: Colors.black38,
            weight: FontWeight.w900,
          ).copyWith(letterSpacing: 1.5),
        ),
      ],
    );
  }
}
