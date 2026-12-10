import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DashboardScreen extends StatefulWidget {
  final VoidCallback? onActivityManagementTap;
  final VoidCallback? onFavoritesTap;
  final VoidCallback? onPlannerTap;
  final VoidCallback? onProfileTap;

  const DashboardScreen({
    super.key,
    this.onActivityManagementTap,
    this.onFavoritesTap,
    this.onPlannerTap,
    this.onProfileTap,
  });

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  static const Color cream = Color(0xFFFAF7F1);
  static const Color teal = Color(0xFF5D8A85);
  static const Color dark = Color(0xFF354B46);
  static const Color mustard = Color(0xFFD9AE54);
  static const Color sage = Color(0xFF8EA88E);
  static const Color terracotta = Color(0xFFBA6D4D);
  static const Color lavender = Color(0xFFE9E2F0);

  final TextEditingController _searchController = TextEditingController();

  int selectedCategory = 0;

  final List<Map<String, dynamic>> activities = [
    {
      'title': 'The Little Seed',
      'category': 'Story World',
      'age': 'Ages 3–6',
      'image': 'assets/activity_cards/little-seed.webp',
      'color': Color(0xFFE9EEDC),
    },
    {
      'title': 'Leaf Rubbings',
      'category': 'Creative Corner',
      'age': 'Ages 5–8',
      'image': 'assets/activity_cards/leaf-rubbings.webp',
      'color': Color(0xFFF4E8D8),
    },
    {
      'title': 'Freeze Dance',
      'category': 'Play Zone',
      'age': 'Ages 3–8',
      'image': 'assets/activity_cards/freeze-dance.webp',
      'color': Color(0xFFE8E3F0),
    },
    {
      'title': 'The Lion and Mouse',
      'category': 'Story World',
      'age': 'Ages 5–9',
      'image': 'assets/activity_cards/lion-and-mouse.webp',
      'color': Color(0xFFF3E5D9),
    },
  ];

  List<Map<String, dynamic>> get filteredActivities {
    final query = _searchController.text.toLowerCase();

    return activities.where((activity) {
      final matchesSearch =
          activity['title'].toString().toLowerCase().contains(query) ||
          activity['category'].toString().toLowerCase().contains(query);

      final categoryNames = [
        'All',
        'Story World',
        'Creative Corner',
        'Play Zone',
      ];

      final matchesCategory =
          selectedCategory == 0 ||
          activity['category'] == categoryNames[selectedCategory];

      return matchesSearch && matchesCategory;
    }).toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  TextStyle get headingStyle =>
      GoogleFonts.fredoka(color: dark, fontWeight: FontWeight.w600);

  TextStyle get bodyStyle =>
      GoogleFonts.nunito(color: dark, fontWeight: FontWeight.w600);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(child: _buildHeader()),
            SliverToBoxAdapter(child: _buildTodaysPick()),
            SliverToBoxAdapter(child: _buildExploreHeading()),
            SliverToBoxAdapter(child: _buildCategories()),
            SliverToBoxAdapter(child: _buildSearch()),
            SliverToBoxAdapter(child: _buildActivityHeading()),
            SliverToBoxAdapter(child: _buildFilters()),
            SliverToBoxAdapter(child: _buildActivityGrid()),
            SliverToBoxAdapter(child: _buildQuickAccess()),
            SliverToBoxAdapter(child: _buildParentTip()),
            const SliverToBoxAdapter(child: SizedBox(height: 24)),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  // HEADER

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 14),
      child: Row(
        children: [
          Expanded(
            child: SizedBox(
              height: 66,
              child: Align(
                alignment: Alignment.centerLeft,
                child: Transform.scale(
                  scale: 1.12,
                  alignment: Alignment.centerLeft,
                  child: Image.asset(
                    'assets/images/wonderspace_logo.png',
                    width: 168,
                    height: 66,
                    fit: BoxFit.contain,
                    alignment: Alignment.centerLeft,
                    errorBuilder: (context, error, stackTrace) {
                      return Text(
                        'WonderSpace',
                        style: headingStyle.copyWith(fontSize: 27, color: teal),
                      );
                    },
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          InkWell(
            onTap: widget.onFavoritesTap,
            borderRadius: BorderRadius.circular(18),
            child: _headerIcon(Icons.favorite_border_rounded),
          ),
          const SizedBox(width: 10),
          InkWell(
            onTap: widget.onProfileTap,
            borderRadius: BorderRadius.circular(18),
            child: Container(
              height: 44,
              width: 44,
              decoration: BoxDecoration(
                color: const Color(0xFFE6EDE2),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.person_outline_rounded,
                color: dark,
                size: 25,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _headerIcon(IconData icon) {
    return Container(
      height: 44,
      width: 44,
      decoration: BoxDecoration(
        color: const Color(0xFFF1E8DC),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Icon(icon, color: terracotta, size: 23),
    );
  }

  // TODAY'S PICK — MAIN FEATURE

  Widget _buildTodaysPick() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                "TODAY'S LITTLE ADVENTURE",
                style: bodyStyle.copyWith(
                  fontSize: 11,
                  letterSpacing: 1.5,
                  color: teal,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const Spacer(),
              const Icon(Icons.auto_awesome_rounded, color: mustard, size: 19),
            ],
          ),
          const SizedBox(height: 12),
          Container(
            width: double.infinity,
            decoration: BoxDecoration(
              color: const Color(0xFFE8EEE3),
              borderRadius: BorderRadius.circular(28),
              border: Border.all(color: const Color(0xFFDCE5D6)),
            ),
            clipBehavior: Clip.antiAlias,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Stack(
                  children: [
                    SizedBox(
                      height: 190,
                      width: double.infinity,
                      child: Image.asset(
                        'assets/activity_cards/little-seed.webp',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const ColoredBox(
                            color: Color(0xFFE0E9D8),
                            child: Center(
                              child: Icon(
                                Icons.eco_rounded,
                                size: 75,
                                color: sage,
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    Positioned(
                      top: 14,
                      left: 14,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 13,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: cream,
                          borderRadius: BorderRadius.circular(30),
                        ),
                        child: Text(
                          '✦  FEATURED ACTIVITY',
                          style: bodyStyle.copyWith(
                            fontSize: 10,
                            letterSpacing: 0.7,
                            color: teal,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(19, 16, 19, 19),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'A tiny seed, a big adventure!',
                        style: headingStyle.copyWith(fontSize: 23),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        'A little story about growing, nature and new beginnings.',
                        style: bodyStyle.copyWith(
                          fontSize: 13,
                          color: dark.withValues(alpha: 0.75),
                          height: 1.4,
                        ),
                      ),
                      const SizedBox(height: 15),
                      Row(
                        children: [
                          _infoChip(Icons.child_care_rounded, 'Ages 3–6'),
                          const SizedBox(width: 8),
                          _infoChip(Icons.menu_book_rounded, 'Story'),
                          const Spacer(),
                          FilledButton(
                            onPressed: widget.onActivityManagementTap,
                            style: FilledButton.styleFrom(
                              backgroundColor: teal,
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 19,
                                vertical: 12,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                              ),
                              elevation: 0,
                            ),
                            child: Text(
                              'Explore',
                              style: bodyStyle.copyWith(
                                color: Colors.white,
                                fontSize: 13,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoChip(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 7),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.75),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, size: 14, color: teal),
          const SizedBox(width: 5),
          Text(label, style: bodyStyle.copyWith(fontSize: 11)),
        ],
      ),
    );
  }

  // CATEGORIES

  Widget _buildExploreHeading() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 13),
      child: Row(
        children: [
          Text(
            'Explore WonderSpace',
            style: headingStyle.copyWith(fontSize: 22),
          ),
          const Spacer(),
          Text(
            'Discover more',
            style: bodyStyle.copyWith(
              color: teal,
              fontSize: 12,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategories() {
    final categories = [
      {
        'title': 'Story World',
        'subtitle': 'Stories & tales',
        'image': 'assets/activity_cards/story-world.webp',
        'color': const Color(0xFFF2E5D9),
      },
      {
        'title': 'Creative Corner',
        'subtitle': 'Make & create',
        'image': 'assets/activity_cards/creative-corner.webp',
        'color': const Color(0xFFE7EBDD),
      },
      {
        'title': 'Play Zone',
        'subtitle': 'Move & play',
        'image': 'assets/activity_cards/play-zone.webp',
        'color': const Color(0xFFEAE4F0),
      },
    ];

    return SizedBox(
      height: 155,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemBuilder: (context, index) {
          final item = categories[index];

          return InkWell(
            onTap: widget.onActivityManagementTap,
            borderRadius: BorderRadius.circular(22),
            child: Container(
              width: 145,
              decoration: BoxDecoration(
                color: item['color'] as Color,
                borderRadius: BorderRadius.circular(22),
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: SizedBox(
                      width: double.infinity,
                      child: Image.asset(
                        item['image'] as String,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Center(
                            child: Icon(
                              Icons.auto_stories_rounded,
                              size: 42,
                              color: teal,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(11, 7, 8, 10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['title'] as String,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: headingStyle.copyWith(fontSize: 14),
                        ),
                        Text(
                          item['subtitle'] as String,
                          style: bodyStyle.copyWith(
                            fontSize: 10,
                            color: dark.withValues(alpha: 0.7),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // SEARCH

  Widget _buildSearch() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 27, 20, 23),
      child: Container(
        height: 53,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(17),
          border: Border.all(color: const Color(0xFFEAE6DE)),
        ),
        child: TextField(
          controller: _searchController,
          onChanged: (_) => setState(() {}),
          style: bodyStyle.copyWith(fontSize: 14),
          decoration: InputDecoration(
            hintText: 'Find a fun activity...',
            hintStyle: bodyStyle.copyWith(
              color: Colors.grey.shade500,
              fontSize: 13,
            ),
            prefixIcon: const Icon(Icons.search_rounded, color: teal, size: 22),
            suffixIcon: IconButton(
              onPressed: () {
                _searchController.clear();
                setState(() {});
              },
              icon: const Icon(
                Icons.close_rounded,
                color: Colors.grey,
                size: 19,
              ),
            ),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 15),
          ),
        ),
      ),
    );
  }

  // ACTIVITY COLLECTION

  Widget _buildActivityHeading() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
      child: Row(
        children: [
          Text('Little adventures', style: headingStyle.copyWith(fontSize: 22)),
          const Spacer(),
          TextButton(
            onPressed: widget.onActivityManagementTap,
            child: Text(
              'See all',
              style: bodyStyle.copyWith(
                color: teal,
                fontSize: 13,
                fontWeight: FontWeight.w900,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFilters() {
    const filters = ['All', 'Stories', 'Create', 'Play'];

    return SizedBox(
      height: 39,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        scrollDirection: Axis.horizontal,
        itemCount: filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 9),
        itemBuilder: (context, index) {
          final isSelected = selectedCategory == index;

          return InkWell(
            onTap: () => setState(() => selectedCategory = index),
            borderRadius: BorderRadius.circular(30),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 17),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: isSelected ? teal : Colors.white,
                borderRadius: BorderRadius.circular(30),
                border: Border.all(
                  color: isSelected ? teal : const Color(0xFFE8E3D9),
                ),
              ),
              child: Text(
                filters[index],
                style: bodyStyle.copyWith(
                  color: isSelected ? Colors.white : dark,
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildActivityGrid() {
    final items = filteredActivities;

    if (items.isEmpty) {
      return Padding(
        padding: const EdgeInsets.all(30),
        child: Center(
          child: Text(
            'No activities found. Try another search!',
            style: bodyStyle.copyWith(fontSize: 13),
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 15, 20, 24),
      child: GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: items.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 13,
          mainAxisSpacing: 13,
          mainAxisExtent: 205,
        ),
        itemBuilder: (context, index) {
          final item = items[index];

          return InkWell(
            onTap: widget.onActivityManagementTap,
            borderRadius: BorderRadius.circular(21),
            child: Container(
              decoration: BoxDecoration(
                color: item['color'] as Color,
                borderRadius: BorderRadius.circular(21),
              ),
              clipBehavior: Clip.antiAlias,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: SizedBox(
                      width: double.infinity,
                      child: Image.asset(
                        item['image'] as String,
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) {
                          return const Center(
                            child: Icon(
                              Icons.toys_rounded,
                              size: 45,
                              color: teal,
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.fromLTRB(11, 9, 11, 11),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item['category'] as String,
                          style: bodyStyle.copyWith(
                            fontSize: 9,
                            color: terracotta,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          item['title'] as String,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: headingStyle.copyWith(fontSize: 15),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          item['age'] as String,
                          style: bodyStyle.copyWith(
                            fontSize: 10,
                            color: dark.withValues(alpha: 0.65),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  // QUICK ACCESS

  Widget _buildQuickAccess() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Your WonderSpace', style: headingStyle.copyWith(fontSize: 22)),
          const SizedBox(height: 13),
          Row(
            children: [
              Expanded(
                child: _quickCard(
                  title: 'Activity\nLibrary',
                  subtitle: 'Manage activities',
                  icon: Icons.auto_stories_rounded,
                  color: const Color(0xFFE4ECE5),
                  iconColor: teal,
                  onTap: widget.onActivityManagementTap,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _quickCard(
                  title: 'My\nFavorites',
                  subtitle: 'Saved activities',
                  icon: Icons.favorite_rounded,
                  color: const Color(0xFFF3E5DC),
                  iconColor: terracotta,
                  onTap: widget.onFavoritesTap,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _quickCard(
                  title: 'Session\nPlanner',
                  subtitle: 'Plan your day',
                  icon: Icons.calendar_month_rounded,
                  color: const Color(0xFFEAE5F0),
                  iconColor: const Color(0xFF88749C),
                  onTap: widget.onPlannerTap,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _quickCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required Color iconColor,
    VoidCallback? onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        height: 139,
        padding: const EdgeInsets.all(11),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: iconColor, size: 25),
            const Spacer(),
            Text(
              title,
              style: headingStyle.copyWith(fontSize: 15, height: 1.05),
            ),
            const SizedBox(height: 4),
            Text(
              subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: bodyStyle.copyWith(
                fontSize: 9,
                color: dark.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // PARENT TIP

  Widget _buildParentTip() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Container(
        padding: const EdgeInsets.all(17),
        decoration: BoxDecoration(
          color: const Color(0xFFF2EBD9),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Row(
          children: [
            Container(
              height: 45,
              width: 45,
              decoration: BoxDecoration(
                color: mustard.withValues(alpha: 0.25),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Icon(
                Icons.lightbulb_outline_rounded,
                color: Color(0xFF9C7734),
                size: 25,
              ),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'A little reminder',
                    style: headingStyle.copyWith(fontSize: 15),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    'The best learning moments often happen when we play together.',
                    style: bodyStyle.copyWith(
                      fontSize: 11,
                      height: 1.4,
                      color: dark.withValues(alpha: 0.75),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // BOTTOM NAVIGATION

  Widget _buildBottomNavigation() {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Colors.grey.shade200)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 9),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem(Icons.home_rounded, 'Home', true, null),
              _navItem(
                Icons.explore_outlined,
                'Explore',
                false,
                widget.onActivityManagementTap,
              ),
              _navItem(
                Icons.favorite_border_rounded,
                'Favorites',
                false,
                widget.onFavoritesTap,
              ),
              _navItem(
                Icons.person_outline_rounded,
                'Profile',
                false,
                widget.onProfileTap,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(
    IconData icon,
    String label,
    bool selected,
    VoidCallback? onTap,
  ) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(15),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 5),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: selected ? teal : Colors.grey.shade500, size: 23),
            const SizedBox(height: 3),
            Text(
              label,
              style: bodyStyle.copyWith(
                fontSize: 10,
                color: selected ? teal : Colors.grey.shade500,
                fontWeight: selected ? FontWeight.w900 : FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
