import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../login_screen.dart';
import '../../features/activities/activity_library.dart';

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

// -----------------------------------------------------------------------------
// MAIN ADMIN DASHBOARD
// -----------------------------------------------------------------------------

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
      const AdminAnalyticsPage(),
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
        titleSpacing: 18,
        title: Row(
          children: [
            Container(
              height: 43,
              width: 43,
              decoration: BoxDecoration(
                color: const Color(0xFFE4EDE2),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Icon(
                Icons.auto_awesome_rounded,
                color: teal,
                size: 25,
              ),
            ),
            const SizedBox(width: 10),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('WonderSpace', style: heading(20)),
                Text(
                  'ADMIN WORKSPACE',
                  style: body(
                    size: 8,
                    color: teal,
                    weight: FontWeight.w900,
                  ).copyWith(letterSpacing: 1.3),
                ),
              ],
            ),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('You are all caught up! ✨'),
                ),
              );
            },
            icon: const Icon(
              Icons.notifications_none_rounded,
              color: green,
            ),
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
            padding: const EdgeInsets.fromLTRB(5, 9, 5, 5),
            child: Row(
              children: [
                _navItem(Icons.space_dashboard_rounded, 'Home', 0),
                _navItem(Icons.analytics_rounded, 'Analytics', 1),
                _navItem(Icons.people_alt_rounded, 'Users', 2),
                _navItem(Icons.auto_stories_rounded, 'Activities', 3),
                _navItem(Icons.settings_rounded, 'Settings', 4),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _navItem(IconData icon, String label, int index) {
    final selected = selectedIndex == index;

    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            selectedIndex = index;
          });
        },
        borderRadius: BorderRadius.circular(14),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(
            vertical: 7,
            horizontal: 2,
          ),
          decoration: BoxDecoration(
            color: selected
                ? const Color(0xFFE7EFE8)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(14),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                icon,
                color: selected ? teal : Colors.black38,
                size: 21,
              ),
              const SizedBox(height: 3),
              Text(
                label,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: body(
                  size: 9,
                  color: selected ? green : Colors.black45,
                  weight: selected
                      ? FontWeight.w900
                      : FontWeight.w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// HOME
// -----------------------------------------------------------------------------

class AdminOverview extends StatelessWidget {
  const AdminOverview({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 30),
      children: [
        const WelcomeBanner(),
        const SizedBox(height: 25),

        const SectionHeading(
          title: 'Your platform at a glance',
          subtitle: 'A little overview of your learning world',
        ),

        const SizedBox(height: 15),

        StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
          stream: FirebaseFirestore.instance
              .collection('users')
              .snapshots(),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return DataNotice(
                title: 'Users could not be loaded',
                message: snapshot.error.toString(),
              );
            }

            if (snapshot.connectionState == ConnectionState.waiting &&
                !snapshot.hasData) {
              return const LoadingView();
            }

            final users = snapshot.data?.docs ?? [];

            final parents = users
                .where((u) => u.data()['role'] == 'parent')
                .length;

            final educators = users
                .where((u) => u.data()['role'] == 'educator')
                .length;

            final admins = users
                .where((u) => u.data()['role'] == 'admin')
                .length;

            return Column(
              children: [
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
                      value: '${users.length}',
                      icon: Icons.people_alt_rounded,
                      color: const Color(0xFFE2EEEA),
                      accent: teal,
                    ),
                    MetricCard(
                      title: 'Parents',
                      value: '$parents',
                      icon: Icons.family_restroom_rounded,
                      color: const Color(0xFFF7EBCF),
                      accent: mustard,
                    ),
                    MetricCard(
                      title: 'Educators',
                      value: '$educators',
                      icon: Icons.school_rounded,
                      color: const Color(0xFFF2E2D9),
                      accent: terracotta,
                    ),
                    MetricCard(
                      title: 'Administrators',
                      value: '$admins',
                      icon: Icons.admin_panel_settings_rounded,
                      color: const Color(0xFFE8EBDD),
                      accent: sage,
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                RoleSummary(
                  parents: parents,
                  educators: educators,
                  admins: admins,
                  total: users.length,
                ),
              ],
            );
          },
        ),

        const SizedBox(height: 25),

        const SectionHeading(
          title: 'Activity overview',
          subtitle: 'Your stories, games and creative activities',
        ),

        const SizedBox(height: 14),

        StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
          stream: FirebaseFirestore.instance
              .collection('activities')
              .snapshots(),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return DataNotice(
                title: 'Activities could not be loaded',
                message: snapshot.error.toString(),
              );
            }

            if (snapshot.connectionState == ConnectionState.waiting &&
                !snapshot.hasData) {
              return const LoadingView();
            }

            final activities = snapshot.data?.docs ?? [];

            final active = activities
                .where((a) => a.data()['isActive'] == true)
                .length;

            final inactive = activities.length - active;

            return Row(
              children: [
                Expanded(
                  child: MetricCard(
                    title: 'Total activities',
                    value: '${activities.length}',
                    icon: Icons.auto_stories_rounded,
                    color: const Color(0xFFE2EEEA),
                    accent: teal,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: MetricCard(
                    title: 'Active activities',
                    value: '$active',
                    icon: Icons.check_circle_outline_rounded,
                    color: const Color(0xFFE8EBDD),
                    accent: sage,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: MetricCard(
                    title: 'Inactive',
                    value: '$inactive',
                    icon: Icons.pause_circle_outline_rounded,
                    color: const Color(0xFFF7EBCF),
                    accent: mustard,
                  ),
                ),
              ],
            );
          },
        ),

        const SizedBox(height: 27),

        const SectionHeading(
          title: 'Explore WonderSpace',
          subtitle: 'Your little learners’ favourite corners',
        ),

        const SizedBox(height: 14),

        ActivityCategoryCard(
          title: 'Story World',
          subtitle: 'Stories full of imagination',
          emoji: '📚',
          color: const Color(0xFFF1E3D9),
          onTap: () => _openActivities(context),
        ),

        const SizedBox(height: 12),

        Row(
          children: [
            Expanded(
              child: SmallCategoryCard(
                title: 'Creative Corner',
                subtitle: 'Make something lovely',
                emoji: '🎨',
                color: const Color(0xFFE6EBDD),
                onTap: () => _openActivities(context),
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: SmallCategoryCard(
                title: 'Play Zone',
                subtitle: 'Move, play and learn',
                emoji: '🎲',
                color: const Color(0xFFF6EACD),
                onTap: () => _openActivities(context),
              ),
            ),
          ],
        ),

        const SizedBox(height: 27),

        const SectionHeading(
          title: 'Recently added',
          subtitle: 'Latest activities in your library',
        ),

        const SizedBox(height: 13),

        const RecentActivities(),

        const SizedBox(height: 25),

        const FooterNote(),
      ],
    );
  }

  void _openActivities(BuildContext context) {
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

// -----------------------------------------------------------------------------
// ANALYTICS
// -----------------------------------------------------------------------------

class AdminAnalyticsPage extends StatefulWidget {
  const AdminAnalyticsPage({super.key});

  @override
  State<AdminAnalyticsPage> createState() =>
      _AdminAnalyticsPageState();
}

class _AdminAnalyticsPageState extends State<AdminAnalyticsPage> {
  int selectedPeriod = 7;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 15, 20, 30),
      children: [
        Text('Platform analytics', style: heading(27)),
        const SizedBox(height: 5),
        Text(
          'Understand your community and content library.',
          style: body(size: 12, color: Colors.black54),
        ),
        const SizedBox(height: 22),

        Text('User statistics', style: heading(20)),
        const SizedBox(height: 12),

        StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
          stream: FirebaseFirestore.instance
              .collection('users')
              .snapshots(),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return DataNotice(message: snapshot.error.toString());
            }

            if (!snapshot.hasData) {
              return const LoadingView();
            }

            final users = snapshot.data!.docs;

            final parents =
                users.where((u) => u.data()['role'] == 'parent').length;

            final educators =
                users.where((u) => u.data()['role'] == 'educator').length;

            final admins =
                users.where((u) => u.data()['role'] == 'admin').length;

            final active =
                users.where((u) => u.data()['isActive'] == true).length;

            return Column(
              children: [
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
                      value: '${users.length}',
                      icon: Icons.people_alt_rounded,
                      color: const Color(0xFFE2EEEA),
                      accent: teal,
                    ),
                    MetricCard(
                      title: 'Parents',
                      value: '$parents',
                      icon: Icons.family_restroom_rounded,
                      color: const Color(0xFFF7EBCF),
                      accent: mustard,
                    ),
                    MetricCard(
                      title: 'Educators',
                      value: '$educators',
                      icon: Icons.school_rounded,
                      color: const Color(0xFFF2E2D9),
                      accent: terracotta,
                    ),
                    MetricCard(
                      title: 'Active accounts',
                      value: '$active',
                      icon: Icons.verified_user_rounded,
                      color: const Color(0xFFE8EBDD),
                      accent: sage,
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                RoleSummary(
                  parents: parents,
                  educators: educators,
                  admins: admins,
                  total: users.length,
                ),
                const SizedBox(height: 22),
                _GrowthSection(
                  users: users,
                  selectedPeriod: selectedPeriod,
                  onPeriodChanged: (value) {
                    setState(() => selectedPeriod = value);
                  },
                ),
              ],
            );
          },
        ),

        const SizedBox(height: 25),

        Text('Activity statistics', style: heading(20)),
        const SizedBox(height: 12),

        StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
          stream: FirebaseFirestore.instance
              .collection('activities')
              .snapshots(),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return DataNotice(message: snapshot.error.toString());
            }

            if (!snapshot.hasData) {
              return const LoadingView();
            }

            final activities = snapshot.data!.docs;

            final active = activities
                .where((a) => a.data()['isActive'] == true)
                .length;

            final categories = <String, int>{};

            for (final activity in activities) {
              final category =
              (activity.data()['category'] ?? 'Uncategorised')
                  .toString();

              categories[category] = (categories[category] ?? 0) + 1;
            }

            return Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: MetricCard(
                        title: 'Total activities',
                        value: '${activities.length}',
                        icon: Icons.auto_stories_rounded,
                        color: const Color(0xFFE2EEEA),
                        accent: teal,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: MetricCard(
                        title: 'Active activities',
                        value: '$active',
                        icon: Icons.check_circle_rounded,
                        color: const Color(0xFFE8EBDD),
                        accent: sage,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                if (categories.isEmpty)
                  const EmptyView(
                    title: 'No categories yet',
                    message: 'Activity categories will appear here.',
                  )
                else
                  ...categories.entries.map(
                        (entry) => _CategoryAnalyticsTile(
                      title: entry.key,
                      count: entry.value,
                      total: activities.length,
                    ),
                  ),
              ],
            );
          },
        ),

        const SizedBox(height: 25),

        Text('Children statistics', style: heading(20)),
        const SizedBox(height: 12),

        StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
          stream: FirebaseFirestore.instance
              .collectionGroup('children')
              .snapshots(),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return DataNotice(
                title: 'Child statistics unavailable',
                message: snapshot.error.toString(),
              );
            }

            if (!snapshot.hasData) {
              return const LoadingView();
            }

            return _InfoTile(
              title: 'Registered children',
              value: '${snapshot.data!.docs.length}',
              subtitle: 'Profiles stored under users/{uid}/children',
              icon: Icons.child_care_rounded,
              color: mustard,
            );
          },
        ),
      ],
    );
  }
}

class _GrowthSection extends StatelessWidget {
  final List<QueryDocumentSnapshot<Map<String, dynamic>>> users;
  final int selectedPeriod;
  final ValueChanged<int> onPeriodChanged;

  const _GrowthSection({
    required this.users,
    required this.selectedPeriod,
    required this.onPeriodChanged,
  });

  DateTime? _readDate(dynamic value) {
    if (value is Timestamp) return value.toDate();
    if (value is DateTime) return value;
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();

    final start = DateTime(now.year, now.month, now.day)
        .subtract(Duration(days: selectedPeriod - 1));

    final counts = List<int>.filled(selectedPeriod, 0);

    for (final user in users) {
      final date = _readDate(user.data()['createdAt']);

      if (date == null) continue;

      final day = DateTime(date.year, date.month, date.day);
      final index = day.difference(start).inDays;

      if (index >= 0 && index < selectedPeriod) {
        counts[index]++;
      }
    }

    final maximum = counts.fold<int>(
      0,
          (previous, value) => value > previous ? value : previous,
    );

    final total = counts.fold<int>(0, (a, b) => a + b);

    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('User growth', style: heading(18)),
          const SizedBox(height: 5),
          Text(
            'New registrations based on createdAt.',
            style: body(size: 11, color: Colors.black54),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 8,
            children: [7, 30, 90].map((days) {
              return ChoiceChip(
                label: Text('$days days'),
                selected: selectedPeriod == days,
                selectedColor: const Color(0xFFE2EEEA),
                onSelected: (_) => onPeriodChanged(days),
              );
            }).toList(),
          ),
          const SizedBox(height: 18),
          SizedBox(
            height: 125,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(counts.length, (index) {
                final height = maximum == 0
                    ? 5.0
                    : 90.0 * counts[index] / maximum;

                return Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 2),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        Text(
                          '${counts[index]}',
                          style: body(size: 9, color: Colors.black54),
                        ),
                        const SizedBox(height: 4),
                        Container(
                          height: height,
                          decoration: BoxDecoration(
                            color: teal,
                            borderRadius: BorderRadius.circular(5),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 12),
          _InfoTile(
            title: 'New registrations',
            value: '$total',
            subtitle: 'During the selected period',
            icon: Icons.person_add_alt_1_rounded,
            color: teal,
          ),
        ],
      ),
    );
  }
}

class _CategoryAnalyticsTile extends StatelessWidget {
  final String title;
  final int count;
  final int total;

  const _CategoryAnalyticsTile({
    required this.title,
    required this.count,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    final progress = total == 0 ? 0.0 : count / total;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(title, style: body(weight: FontWeight.w900)),
              ),
              Text('$count', style: heading(17)),
            ],
          ),
          const SizedBox(height: 10),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: LinearProgressIndicator(
              value: progress,
              minHeight: 8,
              backgroundColor: const Color(0xFFECEFE9),
              valueColor: const AlwaysStoppedAnimation<Color>(teal),
            ),
          ),
        ],
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// USERS PAGE
// -----------------------------------------------------------------------------

class AdminUsersPage extends StatefulWidget {
  const AdminUsersPage({super.key});

  @override
  State<AdminUsersPage> createState() => _AdminUsersPageState();
}

class _AdminUsersPageState extends State<AdminUsersPage> {
  final TextEditingController searchController = TextEditingController();

  String searchQuery = '';
  String selectedRole = 'All';

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 15, 20, 30),
      children: [
        Text('Your community', style: heading(27)),
        const SizedBox(height: 5),
        Text(
          'Manage and view everyone in WonderSpace.',
          style: body(size: 12, color: Colors.black54),
        ),
        const SizedBox(height: 20),

        TextField(
          controller: searchController,
          onChanged: (value) {
            setState(() {
              searchQuery = value.trim().toLowerCase();
            });
          },
          decoration: InputDecoration(
            hintText: 'Search by name or email',
            hintStyle: body(color: Colors.black38),
            prefixIcon: const Icon(
              Icons.search_rounded,
              color: teal,
            ),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 15,
              horizontal: 15,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: BorderSide.none,
            ),
          ),
        ),

        const SizedBox(height: 15),

        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: ['All', 'parent', 'educator', 'admin'].map((role) {
            final selected = selectedRole == role;

            return ChoiceChip(
              label: Text(
                role == 'All' ? 'All users' : _capitalise(role),
              ),
              selected: selected,
              selectedColor: const Color(0xFFE2EEEA),
              labelStyle: body(
                size: 11,
                color: selected ? teal : green,
                weight: FontWeight.w800,
              ),
              onSelected: (_) {
                setState(() {
                  selectedRole = role;
                });
              },
            );
          }).toList(),
        ),

        const SizedBox(height: 20),

        StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
          stream: FirebaseFirestore.instance
              .collection('users')
              .snapshots(),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return DataNotice(
                title: 'Unable to load users',
                message: snapshot.error.toString(),
              );
            }

            if (snapshot.connectionState == ConnectionState.waiting &&
                !snapshot.hasData) {
              return const LoadingView();
            }

            final allUsers = snapshot.data?.docs ?? [];

            final parents = allUsers
                .where((u) => u.data()['role'] == 'parent')
                .length;

            final educators = allUsers
                .where((u) => u.data()['role'] == 'educator')
                .length;

            final admins = allUsers
                .where((u) => u.data()['role'] == 'admin')
                .length;

            final filteredUsers = allUsers.where((doc) {
              final data = doc.data();

              final name = (data['fullName'] ??
                  data['name'] ??
                  data['displayName'] ??
                  '')
                  .toString()
                  .toLowerCase();

              final email = (data['email'] ?? '')
                  .toString()
                  .toLowerCase();

              final role = (data['role'] ?? 'unknown')
                  .toString()
                  .toLowerCase();

              final matchesSearch = name.contains(searchQuery) ||
                  email.contains(searchQuery);

              final matchesRole = selectedRole == 'All' ||
                  role == selectedRole;

              return matchesSearch && matchesRole;
            }).toList();

            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GridView.count(
                  crossAxisCount: 2,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisSpacing: 10,
                  mainAxisSpacing: 10,
                  childAspectRatio: 1.65,
                  children: [
                    MetricCard(
                      title: 'Total users',
                      value: '${allUsers.length}',
                      icon: Icons.people_alt_rounded,
                      color: const Color(0xFFE2EEEA),
                      accent: teal,
                    ),
                    MetricCard(
                      title: 'Parents',
                      value: '$parents',
                      icon: Icons.family_restroom_rounded,
                      color: const Color(0xFFF7EBCF),
                      accent: mustard,
                    ),
                    MetricCard(
                      title: 'Educators',
                      value: '$educators',
                      icon: Icons.school_rounded,
                      color: const Color(0xFFF2E2D9),
                      accent: terracotta,
                    ),
                    MetricCard(
                      title: 'Admins',
                      value: '$admins',
                      icon: Icons.admin_panel_settings_rounded,
                      color: const Color(0xFFE8EBDD),
                      accent: sage,
                    ),
                  ],
                ),

                const SizedBox(height: 25),

                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Registered users', style: heading(20)),
                    Text(
                      '${filteredUsers.length} found',
                      style: body(size: 11, color: Colors.black54),
                    ),
                  ],
                ),

                const SizedBox(height: 12),

                if (filteredUsers.isEmpty)
                  const EmptyView(
                    title: 'No users found',
                    message: 'Try changing your search or role filter.',
                  )
                else
                  ...filteredUsers.map((doc) {
                    final data = doc.data();

                    final name = (data['fullName'] ??
                        data['name'] ??
                        data['displayName'] ??
                        'Unnamed user')
                        .toString();

                    final email =
                    (data['email'] ?? 'No email available').toString();

                    final role =
                    (data['role'] ?? 'unknown').toString();

                    final active = data['isActive'] == true;

                    final image = data['profileImage'];

                    return UserCard(
                      name: name,
                      email: email,
                      role: role,
                      active: active,
                      image: image is String ? image : null,
                      onTap: () => _showUserDetails(
                        context,
                        name,
                        email,
                        role,
                        active,
                        doc.id,
                      ),
                    );
                  }),
              ],
            );
          },
        ),
      ],
    );
  }

  void _showUserDetails(
      BuildContext context,
      String name,
      String email,
      String role,
      bool active,
      String uid,
      ) {
    showModalBottomSheet(
      context: context,
      backgroundColor: cream,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(25),
        ),
      ),
      builder: (_) => Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('User details', style: heading(23)),
            const SizedBox(height: 20),
            _InfoTile(
              title: 'Name',
              value: name,
              subtitle: 'Registered account name',
              icon: Icons.person_rounded,
              color: teal,
            ),
            const SizedBox(height: 10),
            _InfoTile(
              title: 'Email',
              value: email,
              subtitle: 'Account email address',
              icon: Icons.email_rounded,
              color: mustard,
            ),
            const SizedBox(height: 10),
            _InfoTile(
              title: 'Role',
              value: _capitalise(role),
              subtitle: 'Assigned account role',
              icon: Icons.badge_rounded,
              color: terracotta,
            ),
            const SizedBox(height: 10),
            _InfoTile(
              title: 'Account status',
              value: active ? 'Active' : 'Inactive',
              subtitle: 'Based on the isActive field',
              icon: Icons.verified_user_rounded,
              color: sage,
            ),
            const SizedBox(height: 10),
            Text(
              'User ID: $uid',
              style: body(size: 10, color: Colors.black54),
            ),
            const SizedBox(height: 15),
          ],
        ),
      ),
    );
  }
}

// -----------------------------------------------------------------------------
// ACTIVITIES PAGE
// -----------------------------------------------------------------------------

class AdminActivitiesPage extends StatelessWidget {
  const AdminActivitiesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 15, 20, 30),
      children: [
        Text('Activity library', style: heading(27)),
        const SizedBox(height: 5),
        Text(
          'Manage stories, games and creative activities.',
          style: body(size: 12, color: Colors.black54),
        ),
        const SizedBox(height: 20),

        StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
          stream: FirebaseFirestore.instance
              .collection('activities')
              .snapshots(),
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return DataNotice(
                title: 'Unable to load activities',
                message: snapshot.error.toString(),
              );
            }

            if (!snapshot.hasData) {
              return const LoadingView();
            }

            final activities = snapshot.data!.docs;

            final active = activities
                .where((a) => a.data()['isActive'] == true)
                .length;

            return Row(
              children: [
                Expanded(
                  child: MetricCard(
                    title: 'Total activities',
                    value: '${activities.length}',
                    icon: Icons.auto_stories_rounded,
                    color: const Color(0xFFE2EEEA),
                    accent: teal,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: MetricCard(
                    title: 'Active',
                    value: '$active',
                    icon: Icons.check_circle_rounded,
                    color: const Color(0xFFE8EBDD),
                    accent: sage,
                  ),
                ),
              ],
            );
          },
        ),

        const SizedBox(height: 22),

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
                  onPressed: () => _openLibrary(context),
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

        const SizedBox(height: 25),

        const SectionHeading(
          title: 'Your categories',
          subtitle: 'Explore your activity collections',
        ),

        const SizedBox(height: 14),

        ActivityCategoryCard(
          title: 'Story World',
          subtitle: 'Stories and imagination',
          emoji: '📚',
          color: const Color(0xFFF1E3D9),
          onTap: () => _openLibrary(context),
        ),

        const SizedBox(height: 12),

        SmallCategoryCard(
          title: 'Creative Corner',
          subtitle: 'Arts, crafts and creativity',
          emoji: '🎨',
          color: const Color(0xFFE6EBDD),
          onTap: () => _openLibrary(context),
        ),

        const SizedBox(height: 12),

        SmallCategoryCard(
          title: 'Play Zone',
          subtitle: 'Games and movement',
          emoji: '🎲',
          color: const Color(0xFFF6EACD),
          onTap: () => _openLibrary(context),
        ),
      ],
    );
  }

  void _openLibrary(BuildContext context) {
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

// -----------------------------------------------------------------------------
// SETTINGS
// -----------------------------------------------------------------------------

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
      padding: const EdgeInsets.fromLTRB(20, 15, 20, 30),
      children: [
        Text('Settings', style: heading(27)),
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
                    onPressed: () =>
                        Navigator.pop(dialogContext, false),
                    child: const Text('Cancel'),
                  ),
                  TextButton(
                    onPressed: () =>
                        Navigator.pop(dialogContext, true),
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

// -----------------------------------------------------------------------------
// REUSABLE UI COMPONENTS
// -----------------------------------------------------------------------------

class WelcomeBanner extends StatelessWidget {
  const WelcomeBanner({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: const Color(0xFF5D8A85),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: green.withValues(alpha: 0.08),
            blurRadius: 18,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'HELLO, ADMIN!',
                  style: body(
                    size: 11,
                    color: mustard,
                    weight: FontWeight.w900,
                  ).copyWith(letterSpacing: 1.5),
                ),
                const SizedBox(height: 12),
                Text(
                  'Welcome Back!',
                  style: GoogleFonts.fredoka(
                    fontSize: 29,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 9),
                Text(
                  'Manage your WonderSpace community and learning activities.',
                  style: body(
                    size: 12,
                    color: Colors.white70,
                    weight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          const Icon(
            Icons.auto_awesome_rounded,
            color: mustard,
            size: 55,
          ),
        ],
      ),
    );
  }
}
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
        Text(title, style: heading(20)),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: body(size: 11, color: Colors.black54),
        ),
      ],
    );
  }
}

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
          Icon(icon, color: accent, size: 24),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: heading(25),
              ),
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: body(size: 10, weight: FontWeight.w900),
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
    final other = (total - parents - educators - admins).clamp(0, total);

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
          const SizedBox(height: 14),
          ClipRRect(
            borderRadius: BorderRadius.circular(20),
            child: SizedBox(
              height: 10,
              child: total == 0
                  ? Container(color: Colors.black12)
                  : Row(
                children: [
                  Expanded(
                    flex: parents,
                    child: Container(color: teal),
                  ),
                  Expanded(
                    flex: educators,
                    child: Container(color: mustard),
                  ),
                  Expanded(
                    flex: admins,
                    child: Container(color: terracotta),
                  ),
                  if (other > 0)
                    Expanded(
                      flex: other,
                      child: Container(color: Colors.black12),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 14,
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
                'No user accounts found.',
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
        Text(
          label,
          style: body(size: 10, color: Colors.black54),
        ),
      ],
    );
  }
}

class ActivityCategoryCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String emoji;
  final Color color;
  final VoidCallback onTap;

  const ActivityCategoryCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.emoji,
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
          height: 135,
          child: Row(
            children: [
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(17),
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
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(
                width: 125,
                child: Center(
                  child: Text(
                    emoji,
                    style: const TextStyle(fontSize: 65),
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
  final String emoji;
  final Color color;
  final VoidCallback onTap;

  const SmallCategoryCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.emoji,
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
        child: Padding(
          padding: const EdgeInsets.all(13),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Text(
                  emoji,
                  style: const TextStyle(fontSize: 48),
                ),
              ),
              const SizedBox(height: 10),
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
      ),
    );
  }
}

class RecentActivities extends StatelessWidget {
  const RecentActivities({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: FirebaseFirestore.instance
          .collection('activities')
          .snapshots(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return DataNotice(message: snapshot.error.toString());
        }

        if (!snapshot.hasData) {
          return const LoadingView();
        }

        final activities = snapshot.data!.docs;

        if (activities.isEmpty) {
          return const EmptyView(
            title: 'Your library is waiting',
            message: 'Add your first activity to see it here.',
          );
        }

        return Column(
          children: activities.take(4).map((doc) {
            final data = doc.data();

            final title =
            (data['title'] ?? 'Untitled activity').toString();

            final category =
            (data['category'] ?? 'Activity').toString();

            final active = data['isActive'] == true;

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
                          style: body(weight: FontWeight.w900),
                        ),
                        Text(
                          category,
                          style: body(
                            size: 10,
                            color: Colors.black54,
                          ),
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
                      color: active
                          ? const Color(0xFFE4EFE5)
                          : const Color(0xFFF7EBCF),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      active ? 'Active' : 'Inactive',
                      style: body(
                        size: 9,
                        color: active ? teal : mustard,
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
    );
  }
}

class UserCard extends StatelessWidget {
  final String name;
  final String email;
  final String role;
  final bool active;
  final String? image;
  final VoidCallback onTap;

  const UserCard({
    super.key,
    required this.name,
    required this.email,
    required this.role,
    required this.active,
    required this.image,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(13),
          child: Row(
            children: [
              CircleAvatar(
                radius: 24,
                backgroundColor: const Color(0xFFE4EDE2),
                backgroundImage:
                image != null && image!.isNotEmpty
                    ? NetworkImage(image!)
                    : null,
                child: image == null || image!.isEmpty
                    ? const Icon(Icons.person_rounded, color: teal)
                    : null,
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: body(weight: FontWeight.w900),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      email,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: body(size: 10, color: Colors.black54),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      _capitalise(role),
                      style: body(
                        size: 9,
                        color: teal,
                        weight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 7),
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
              const SizedBox(width: 3),
              const Icon(
                Icons.chevron_right_rounded,
                color: Colors.black38,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  final String title;
  final String value;
  final String subtitle;
  final IconData icon;
  final Color color;

  const _InfoTile({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.icon,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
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
              color: color.withValues(alpha: 0.15),
              borderRadius: BorderRadius.circular(13),
            ),
            child: Icon(icon, color: color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: body(weight: FontWeight.w900)),
                Text(
                  subtitle,
                  style: body(size: 10, color: Colors.black54),
                ),
              ],
            ),
          ),
          Text(value, style: heading(21)),
        ],
      ),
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
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(17),
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 5,
        ),
        leading: Icon(icon, color: color),
        title: Text(
          title,
          style: body(weight: FontWeight.w900),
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

class DataNotice extends StatelessWidget {
  final String message;
  final String title;

  const DataNotice({
    super.key,
    required this.message,
    this.title = 'Something went wrong',
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: const Color(0xFFFFF0E9),
        borderRadius: BorderRadius.circular(17),
        border: Border.all(
          color: terracotta.withValues(alpha: 0.25),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const Icon(
                Icons.warning_amber_rounded,
                color: terracotta,
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: body(
                    color: terracotta,
                    weight: FontWeight.w900,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            message,
            style: body(size: 10, color: green),
          ),
        ],
      ),
    );
  }
}

class LoadingView extends StatelessWidget {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.all(25),
      child: Center(
        child: CircularProgressIndicator(color: teal),
      ),
    );
  }
}

class EmptyView extends StatelessWidget {
  final String title;
  final String message;

  const EmptyView({
    super.key,
    required this.title,
    required this.message,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          const Icon(
            Icons.inbox_rounded,
            size: 40,
            color: teal,
          ),
          const SizedBox(height: 10),
          Text(title, style: heading(18)),
          const SizedBox(height: 5),
          Text(
            message,
            textAlign: TextAlign.center,
            style: body(size: 11, color: Colors.black54),
          ),
        ],
      ),
    );
  }
}

class FooterNote extends StatelessWidget {
  const FooterNote({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(
        'WonderSpace • Made for little minds and big imaginations ✨',
        textAlign: TextAlign.center,
        style: body(size: 10, color: Colors.black45),
      ),
    );
  }
}

String _capitalise(String value) {
  if (value.isEmpty) return value;
  return value[0].toUpperCase() + value.substring(1);
}