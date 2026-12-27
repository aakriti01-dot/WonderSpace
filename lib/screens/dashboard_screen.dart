import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'child_profile_screen.dart';
import '../services/child_service.dart';
import '../features/activities/activity_library.dart';
import '../viewmodels/user_view_model.dart';
import '../features/activities/story_world_screen.dart';

class DashboardScreen extends StatefulWidget {
  final VoidCallback? onActivityManagementTap;
  final VoidCallback? onFavoritesTap;
  final VoidCallback? onPlannerTap;
  final VoidCallback? onProfileTap;
  final VoidCallback? onExploreTap;
  final ValueChanged<String>? onActivityTap;

  const DashboardScreen({
    super.key,
    this.onActivityManagementTap,
    this.onFavoritesTap,
    this.onPlannerTap,
    this.onProfileTap,
    this.onExploreTap,
    this.onActivityTap,
  });

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final ChildService _childService = ChildService();
  final UserViewModel _userViewModel = UserViewModel();
  static const Color cream = Color(0xFFFAF7F1);
  static const Color teal = Color(0xFF5D8A85);
  static const Color mustard = Color(0xFFD9AE54);
  static const Color terracotta = Color(0xFFBA6D4D);
  static const Color sage = Color(0xFF8EA88E);
  static const Color dark = Color(0xFF354B46);

  final TextEditingController _searchController = TextEditingController();

  late Future<String?> _parentNameFuture;

  String selectedCategory = 'All';
  String searchQuery = '';
  int selectedNav = 0;

  final Set<String> favorites = {};
  final Set<String> recentlyOpened = {};

  final List<Activity> activities = [
    Activity(
      title: 'The Little Seed',
      category: 'Story World',
      age: '3–8 years',
      duration: '10 min',
      image: 'assets/activity_cards/little-seed.webp',
      description: 'A tiny seed with a big dream.',
      color: Color(0xFFE5EEDC),
      isPopular: true,
      isNew: true,
      type: 'Indoor',
      materials: 'Storybook',
    ),
    Activity(
      title: 'The Lion and the Mouse',
      category: 'Story World',
      age: '4–8 years',
      duration: '10 min',
      image: 'assets/activity_cards/lion-and-mouse.webp',
      description: 'A story about kindness and friendship.',
      color: Color(0xFFF5E6C9),
      isPopular: true,
      type: 'Indoor',
      materials: 'Storybook',
    ),
    Activity(
      title: 'Leaf Rubbings',
      category: 'Creative Corner',
      age: '5–10 years',
      duration: '20 min',
      image: 'assets/activity_cards/leaf-rubbings.webp',
      description: 'Explore nature through creative art.',
      color: Color(0xFFE5EEDC),
      isNew: true,
      type: 'Indoor',
      materials: 'Paper, leaves and crayons',
    ),
    Activity(
      title: 'Freeze Dance',
      category: 'Play Zone',
      age: '3–8 years',
      duration: '15 min',
      image: 'assets/activity_cards/freeze-dance.webp',
      description: 'Dance, move and freeze!',
      color: Color(0xFFF8E3D8),
      isPopular: true,
      type: 'Indoor',
      materials: 'Music',
    ),
    Activity(
      title: 'Paper Chain Art',
      category: 'Creative Corner',
      age: '4–9 years',
      duration: '25 min',
      image: 'assets/activity_cards/paper-chain.webp',
      description: 'Create colourful paper chains.',
      color: Color(0xFFF4E8C9),
      type: 'Indoor',
      materials: 'Paper and glue',
    ),
    Activity(
      title: 'Nature Colour Hunt',
      category: 'Play Zone',
      age: '4–10 years',
      duration: '20 min',
      image: 'assets/activity_cards/nature-colour-hunt.webp',
      description: 'Find colours hidden in nature.',
      color: Color(0xFFE2EBDD),
      isNew: true,
      type: 'Outdoor',
      materials: 'Nothing needed',
    ),
    Activity(
      title: 'Sock Toss',
      category: 'Play Zone',
      age: '3–7 years',
      duration: '10 min',
      image: 'assets/activity_cards/sock-toss.webp',
      description: 'A fun indoor coordination game.',
      color: Color(0xFFF4E3D8),
      type: 'Indoor',
      materials: 'Socks and basket',
    ),
    Activity(
      title: 'Story Charades',
      category: 'Story World',
      age: '5–10 years',
      duration: '15 min',
      image: 'assets/activity_cards/story-charades.webp',
      description: 'Act out your favourite characters.',
      color: Color(0xFFE9E5F2),
      type: 'Indoor',
      materials: 'Nothing needed',
    ),
    Activity(
      title: 'Shadow Tag',
      category: 'Play Zone',
      age: '5–10 years',
      duration: '15 min',
      image: 'assets/activity_cards/shadow-tag.webp',
      description: 'A playful game using shadows.',
      color: Color(0xFFE3EBDD),
      type: 'Outdoor',
      materials: 'Sunshine',
    ),
  ];

  final List<_Category> categories = [
    _Category(
      title: 'Story World',
      subtitle: 'Read & imagine',
      image: 'assets/activity_cards/story-world.webp',
      color: Color(0xFFF4E3D8),
      icon: Icons.menu_book_rounded,
    ),
    _Category(
      title: 'Creative Corner',
      subtitle: 'Make & create',
      image: 'assets/activity_cards/creative-corner.webp',
      color: Color(0xFFF4EBCF),
      icon: Icons.palette_rounded,
    ),
    _Category(
      title: 'Play Zone',
      subtitle: 'Move & play',
      image: 'assets/activity_cards/play-zone.webp',
      color: Color(0xFFE3EBDD),
      icon: Icons.sports_esports_rounded,
    ),
  ];

  final List<_Adventure> adventures = [
    _Adventure(
      title: 'Indoor Fun',
      subtitle: 'Cosy games & activities',
      image: 'assets/activity_cards/freeze-dance.webp',
      color: Color(0xFFF1E5DC),
      type: 'Indoor',
    ),
    _Adventure(
      title: 'Outdoor Fun',
      subtitle: 'Explore the world',
      image: 'assets/activity_cards/nature-colour-hunt.webp',
      color: Color(0xFFE5EEE3),
      type: 'Outdoor',
    ),
    _Adventure(
      title: 'Learning Games',
      subtitle: 'Learn while playing',
      image: 'assets/activity_cards/story-charades.webp',
      color: Color(0xFFE9E5F1),
      type: 'Learning',
    ),
  ];

  final List<_Challenge> challenges = [
    _Challenge(
      title: 'Find 3 colours in nature',
      subtitle: 'Can you find something green, yellow and red?',
      duration: '5–10 min',
      icon: Icons.eco_rounded,
      color: Color(0xFFE5EEE3),
    ),
    _Challenge(
      title: 'Create a paper masterpiece',
      subtitle: 'Make something wonderful using paper.',
      duration: '10–15 min',
      icon: Icons.palette_rounded,
      color: Color(0xFFF4E8D7),
    ),
    _Challenge(
      title: 'Tell a story together',
      subtitle: 'Make up a story with three characters.',
      duration: '5–10 min',
      icon: Icons.auto_stories_rounded,
      color: Color(0xFFECE5F1),
    ),
  ];

  final List<_ParentTip> parentTips = [
    _ParentTip(
      title: 'Make reading a little ritual',
      description:
      'Ten minutes of shared reading can become a beautiful daily habit.',
      image: 'assets/activity_cards/story-world.webp',
    ),
    _ParentTip(
      title: 'Let imagination lead',
      description: 'Give children the freedom to explore their own ideas while creating.',
      image: 'assets/activity_cards/creative-corner.webp',
    ),
    _ParentTip(
      title: 'Make time for outdoor play',
      description: 'A little time outside can inspire curiosity and discovery.',
      image: 'assets/activity_cards/nature-colour-hunt.webp',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _parentNameFuture = _getParentName();
  }

  Future<String?> _getParentName() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return null;

    final profile = await _userViewModel.loadUserProfile(user.uid);
    final fullName = profile?.fullName.trim();

    if (fullName != null && fullName.isNotEmpty) {
      return fullName.split(' ').first;
    }

    return user.displayName?.split(' ').first ?? user.email?.split('@').first;
  }

  String get greeting {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning';
    if (hour < 17) return 'Good afternoon';
    return 'Good evening';
  }

  Activity get todaysPick => activities.first;

  List<Activity> get recentlyOpenedActivities {
    return activities
        .where((activity) => recentlyOpened.contains(activity.title))
        .toList()
        .reversed
        .toList();
  }

  @override
  void dispose() {
    _searchController.dispose();
    _userViewModel.dispose();
    super.dispose();
  }

  void _toggleFavorite(String title) {
    setState(() {
      if (favorites.contains(title)) {
        favorites.remove(title);
      } else {
        favorites.add(title);
      }
    });
  }

  void _openActivity(String title) {
    setState(() {
      recentlyOpened.remove(title);
      recentlyOpened.add(title);
    });

    if (widget.onActivityTap != null) {
      widget.onActivityTap!(title);
    } else {
      _showMessage('Activity selected: $title');
    }
  }

  void _selectCategory(String category) {
    setState(() {
      selectedCategory = category;
      searchQuery = '';
      _searchController.clear();
    });

    if (category == 'Story World') {
      Navigator.of(context).push(
        MaterialPageRoute<void>(
          builder: (_) => const StoryWorldScreen(),
        ),
      );
      return;
    }

    if (widget.onExploreTap != null) {
      widget.onExploreTap!();
      return;
    }

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => ActivityLibraryScreen(
          showManagement: false,
          firestore: FirebaseFirestore.instance,
          initialCategory: category == 'All' ? null : category,
        ),
      ),
    );
  }

  void _showMessage(String message) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          message,
          style: GoogleFonts.nunito(fontWeight: FontWeight.w700),
        ),
        behavior: SnackBarBehavior.floating,
        backgroundColor: dark,
      ),
    );
  }

  void _openNavigation(int index) {
    setState(() => selectedNav = index);

    switch (index) {
      case 0:
        break;
      case 1:
        widget.onExploreTap?.call();
        break;
      case 2:
        if (widget.onFavoritesTap != null) {
          widget.onFavoritesTap!();
        } else {
          _showMessage('Favorites page is not connected yet.');
        }
        break;
      case 3:
        if (widget.onPlannerTap != null) {
          widget.onPlannerTap!();
        } else {
          _showMessage('Planner page is not connected yet.');
        }
        break;
      case 4:
        widget.onProfileTap?.call();
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(child: _buildHeader()),
            SliverToBoxAdapter(child: _buildSearch()),
            SliverToBoxAdapter(child: _buildGreeting()),
            SliverToBoxAdapter(child: _buildTodaysPick()),
            SliverToBoxAdapter(child: _buildCategories()),
            SliverToBoxAdapter(child: _buildContinueSection()),
            SliverToBoxAdapter(child: _buildInspiration()),
            SliverToBoxAdapter(child: _buildDailyChallenge()),
            SliverToBoxAdapter(child: _buildAdventureSection()),
            SliverToBoxAdapter(child: _buildSeasonalCorner()),
            SliverToBoxAdapter(child: _buildChildProfileCard()),
            SliverToBoxAdapter(child: _buildParentWorkspace()),
            SliverToBoxAdapter(child: _buildJourneySection()),
            SliverToBoxAdapter(child: _buildParentTip()),
            const SliverToBoxAdapter(child: SizedBox(height: 30)),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }

  // HEADER

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 10, 14, 15),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          RichText(
            text: TextSpan(
              style: GoogleFonts.fredoka(
                fontSize: 32,
                fontWeight: FontWeight.w600,
                letterSpacing: -0.5,
                height: 1,
              ),
              children: const [
                TextSpan(
                  text: 'W',
                  style: TextStyle(color: Color(0xFF397F78)),
                ),
                TextSpan(
                  text: 'o',
                  style: TextStyle(color: Color(0xFFEAC182)),
                ),
                TextSpan(
                  text: 'n',
                  style: TextStyle(color: Color(0xFFD3876E)),
                ),
                TextSpan(
                  text: 'd',
                  style: TextStyle(color: Color(0xFF79A77B)),
                ),
                TextSpan(
                  text: 'e',
                  style: TextStyle(color: Color(0xFFEAC182)),
                ),
                TextSpan(
                  text: 'r',
                  style: TextStyle(color: Color(0xFF397F78)),
                ),
                TextSpan(
                  text: 's',
                  style: TextStyle(color: Color(0xFFD3876E)),
                ),
                TextSpan(
                  text: 'p',
                  style: TextStyle(color: Color(0xFF79A77B)),
                ),
                TextSpan(
                  text: 'a',
                  style: TextStyle(color: Color(0xFFEAC182)),
                ),
                TextSpan(
                  text: 'c',
                  style: TextStyle(color: Color(0xFF397F78)),
                ),
                TextSpan(
                  text: 'e',
                  style: TextStyle(color: Color(0xFFD3876E)),
                ),
              ],
            ),
          ),
          const Spacer(),
          _roundIconButton(
            Icons.notifications_none_rounded,
                () => _showMessage('You are all caught up!'),
          ),
          const SizedBox(width: 8),
          _roundIconButton(
            Icons.person_outline_rounded,
                () => widget.onProfileTap?.call(),
          ),
        ],
      ),
    );
  }

  Widget _roundIconButton(IconData icon, VoidCallback onTap) {
    return Material(
      color: Colors.white,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: onTap,
        child: SizedBox(
          height: 35,
          width: 35,
          child: Icon(icon, color: teal, size: 19),
        ),
      ),
    );
  }

  // SEARCH

  Widget _buildSearch() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 18),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(17),
          boxShadow: [
            BoxShadow(
              color: dark.withValues(alpha: 0.04),
              blurRadius: 12,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: TextField(
          controller: _searchController,
          onChanged: (value) {
            setState(() => searchQuery = value);
          },
          style: GoogleFonts.nunito(color: dark),
          decoration: InputDecoration(
            hintText: 'Find a story, game or activity...',
            hintStyle: GoogleFonts.nunito(
              color: Colors.grey.shade500,
              fontSize: 13,
            ),
            prefixIcon: const Icon(Icons.search_rounded, color: teal),
            suffixIcon: IconButton(
              onPressed: _showFilters,
              icon: const Icon(Icons.tune_rounded, color: terracotta),
            ),
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(vertical: 15),
          ),
        ),
      ),
    );
  }

  // GREETING

  Widget _buildGreeting() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
      child: FutureBuilder<String?>(
        future: _parentNameFuture,
        builder: (context, snapshot) {
          final name = snapshot.data ?? 'there';

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$greeting, $name!',
                style: GoogleFonts.nunito(
                  color: dark,
                  fontSize: 21,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                'Ready for a little adventure? ✨',
                style: GoogleFonts.nunito(
                  color: dark.withValues(alpha: 0.65),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  void _showFilters() {
    showModalBottomSheet(
      context: context,
      backgroundColor: cream,
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(25)),
      ),
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setSheetState) {
            final options = [
              'All',
              'Story World',
              'Creative Corner',
              'Play Zone',
            ];

            return Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Find your kind of fun',
                    style: GoogleFonts.nunito(
                      color: dark,
                      fontSize: 22,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Choose a category to explore.',
                    style: GoogleFonts.nunito(color: Colors.black54),
                  ),
                  const SizedBox(height: 18),
                  Wrap(
                    spacing: 9,
                    runSpacing: 9,
                    children: options.map((option) {
                      final selected = selectedCategory == option;

                      return ChoiceChip(
                        label: Text(option),
                        selected: selected,
                        selectedColor: teal.withValues(alpha: 0.2),
                        backgroundColor: Colors.white,
                        labelStyle: GoogleFonts.nunito(
                          color: dark,
                          fontWeight: FontWeight.w700,
                        ),
                        onSelected: (_) {
                          setState(() => selectedCategory = option);
                          setSheetState(() {});
                        },
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        widget.onExploreTap?.call();
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: teal,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                      child: Text(
                        'Explore activities',
                        style: GoogleFonts.nunito(fontWeight: FontWeight.w800),
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            );
          },
        );
      },
    );
  }

  // TODAY'S PICK

  Widget _buildTodaysPick() {
    final activity = todaysPick;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 18),
      child: Container(
        padding: const EdgeInsets.all(11),
        decoration: BoxDecoration(
          color: const Color(0xFFE8EEE2),
          borderRadius: BorderRadius.circular(23),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _sectionBadge('TODAY’S PICK', mustard),
                Row(
                  children: [
                    const Icon(
                      Icons.auto_awesome_rounded,
                      color: mustard,
                      size: 15,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      'Handpicked for today',
                      style: GoogleFonts.nunito(
                        color: dark.withValues(alpha: 0.7),
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 10),
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(15),
                  child: _activityImage(
                    activity.image,
                    width: 100,
                    height: 100,
                  ),
                ),
                const SizedBox(width: 11),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        activity.title,
                        style: GoogleFonts.nunito(
                          fontSize: 17,
                          color: dark,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        activity.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: GoogleFonts.nunito(
                          color: dark.withValues(alpha: 0.7),
                          fontSize: 11,
                          height: 1.35,
                        ),
                      ),
                      const SizedBox(height: 7),
                      Wrap(
                        spacing: 9,
                        children: [
                          _smallInfo(Icons.schedule_rounded, activity.duration),
                          _smallInfo(Icons.child_care_rounded, activity.age),
                        ],
                      ),
                      const SizedBox(height: 8),
                      SizedBox(
                        height: 30,
                        child: ElevatedButton(
                          onPressed: () => _openActivity(activity.title),
                          style: ElevatedButton.styleFrom(
                            backgroundColor: teal,
                            foregroundColor: Colors.white,
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            elevation: 0,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(11),
                            ),
                          ),
                          child: Text(
                            'Start exploring  →',
                            style: GoogleFonts.nunito(
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _smallInfo(IconData icon, String text) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 13, color: teal),
        const SizedBox(width: 3),
        Text(
          text,
          style: GoogleFonts.nunito(
            fontSize: 10,
            color: dark,
            fontWeight: FontWeight.w700,
          ),
        ),
      ],
    );
  }

  Widget _sectionBadge(String text, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: color.withValues(alpha: 0.23),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        text,
        style: GoogleFonts.nunito(
          color: dark,
          fontWeight: FontWeight.w900,
          fontSize: 9,
          letterSpacing: 0.6,
        ),
      ),
    );
  }

  // EXPLORE CATEGORIES

  Widget _buildCategories() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle(
            'A world full of wonder',
            'Where would you like to go today?',
          ),
          const SizedBox(height: 13),
          SizedBox(
            height: 176,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final category = categories[index];

                return GestureDetector(
                  onTap: () => _selectCategory(category.title),
                  child: Container(
                    width: 155,
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      color: category.color,
                      borderRadius: BorderRadius.circular(19),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(13),
                            child: _activityImage(
                              category.image,
                              width: double.infinity,
                              height: double.infinity,
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          category.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.nunito(
                            color: dark,
                            fontSize: 13,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        Text(
                          category.subtitle,
                          style: GoogleFonts.nunito(
                            color: dark.withValues(alpha: 0.7),
                            fontSize: 10,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // CONTINUE YOUR ADVENTURE

  Widget _buildContinueSection() {
    final items = recentlyOpenedActivities;

    if (items.isEmpty) return const SizedBox.shrink();

    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle(
            'Continue your adventure',
            'Pick up where you left off.',
          ),
          const SizedBox(height: 12),
          SizedBox(
            height: 125,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: items.length,
              separatorBuilder: (_, __) => const SizedBox(width: 11),
              itemBuilder: (context, index) {
                final activity = items[index];

                return GestureDetector(
                  onTap: () => _openActivity(activity.title),
                  child: Container(
                    width: 255,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(17),
                    ),
                    child: Row(
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: _activityImage(
                            activity.image,
                            width: 95,
                            height: 105,
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                activity.title,
                                maxLines: 2,
                                style: GoogleFonts.nunito(
                                  color: dark,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w900,
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                activity.duration,
                                style: GoogleFonts.nunito(
                                  color: Colors.black54,
                                  fontSize: 11,
                                ),
                              ),
                              const SizedBox(height: 7),
                              Text(
                                'Continue →',
                                style: GoogleFonts.nunito(
                                  color: teal,
                                  fontWeight: FontWeight.w900,
                                  fontSize: 11,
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
          ),
        ],
      ),
    );
  }

  // INSPIRATION

  Widget _buildInspiration() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle(
            'A little inspiration',
            'Small ideas for wonderful moments.',
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                  child: _inspirationCard(
                    title: 'Creative time',
                    subtitle: 'Little hands, big ideas.',
                    image: 'assets/activity_cards/creative-corner.webp',
                    color: const Color(0xFFF1E8F0),
                    onTap: () => _selectCategory('Creative Corner'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _inspirationCard(
                    title: 'Nature adventure',
                    subtitle: 'Explore outside!',
                    image: 'assets/activity_cards/nature-colour-hunt.webp',
                    color: const Color(0xFFE5EEE8),
                    onTap: () => _openActivity('Nature Colour Hunt'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _inspirationCard({
    required String title,
    required String subtitle,
    required String image,
    required Color color,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(19),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(13),
              child: _activityImage(image, width: double.infinity, height: 105),
            ),
            const SizedBox(height: 9),
            Text(
              title,
              style: GoogleFonts.nunito(
                color: dark,
                fontSize: 15,
                fontWeight: FontWeight.w900,
              ),
            ),
            Text(
              subtitle,
              maxLines: 2,
              style: GoogleFonts.nunito(
                color: dark.withValues(alpha: 0.7),
                fontSize: 10,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // DAILY CHALLENGE

  Widget _buildDailyChallenge() {
    final challenge =
    challenges[DateTime.now().difference(DateTime(2026, 1, 1)).inDays %
        challenges.length];

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 25),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: challenge.color,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Icon(
                      Icons.auto_awesome_rounded,
                      color: terracotta,
                      size: 19,
                    ),
                    const SizedBox(width: 7),
                    Text(
                      'Today’s little challenge',
                      style: GoogleFonts.nunito(
                        color: dark,
                        fontSize: 16,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ],
                ),
                _sectionBadge('DAILY FUN', mustard),
              ],
            ),
            const SizedBox(height: 13),
            Row(
              children: [
                Container(
                  height: 67,
                  width: 67,
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.65),
                    borderRadius: BorderRadius.circular(17),
                  ),
                  child: Icon(challenge.icon, color: teal, size: 35),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        challenge.title,
                        style: GoogleFonts.nunito(
                          color: dark,
                          fontSize: 15,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        challenge.subtitle,
                        style: GoogleFonts.nunito(
                          color: dark.withValues(alpha: 0.7),
                          fontSize: 11,
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        '⏱ ${challenge.duration}',
                        style: GoogleFonts.nunito(
                          color: dark,
                          fontWeight: FontWeight.w800,
                          fontSize: 10,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // ADVENTURE TYPES

  Widget _buildAdventureSection() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle('Pick your adventure', 'What are we in the mood for?'),
          const SizedBox(height: 12),
          SizedBox(
            height: 153,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: adventures.length,
              separatorBuilder: (_, __) => const SizedBox(width: 12),
              itemBuilder: (context, index) {
                final adventure = adventures[index];

                return GestureDetector(
                  onTap: () => _openAdventure(adventure.type),
                  child: Container(
                    width: 150,
                    padding: const EdgeInsets.all(9),
                    decoration: BoxDecoration(
                      color: adventure.color,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: _activityImage(
                              adventure.image,
                              width: double.infinity,
                              height: double.infinity,
                            ),
                          ),
                        ),
                        const SizedBox(height: 7),
                        Text(
                          adventure.title,
                          style: GoogleFonts.nunito(
                            color: dark,
                            fontSize: 14,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        Text(
                          adventure.subtitle,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.nunito(
                            color: dark.withValues(alpha: 0.7),
                            fontSize: 9,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _openAdventure(String type) {
    final matches = activities.where((activity) {
      if (type == 'Learning') {
        return activity.category == 'Story World' ||
            activity.category == 'Creative Corner';
      }
      return activity.type == type;
    }).toList();

    if (matches.isEmpty) {
      _showMessage('More $type activities are coming soon!');
      return;
    }

    _showActivityResults('$type activities', matches);
  }

  void _showActivityResults(String title, List<Activity> items) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: cream,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.nunito(
                    fontSize: 22,
                    color: dark,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 14),
                ...items.map(
                      (activity) => ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: _activityImage(
                        activity.image,
                        width: 52,
                        height: 52,
                      ),
                    ),
                    title: Text(
                      activity.title,
                      style: GoogleFonts.nunito(
                        fontWeight: FontWeight.w800,
                        color: dark,
                      ),
                    ),
                    subtitle: Text(
                      '${activity.age} · ${activity.duration}',
                      style: GoogleFonts.nunito(fontSize: 11),
                    ),
                    trailing: const Icon(
                      Icons.arrow_forward_ios_rounded,
                      color: teal,
                      size: 16,
                    ),
                    onTap: () {
                      Navigator.pop(context);
                      _openActivity(activity.title);
                    },
                  ),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        );
      },
    );
  }

  // SEASONAL CORNER

  Widget _buildSeasonalCorner() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 25),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Color(0xFFF4E6D5), Color(0xFFE9E8D9)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          borderRadius: BorderRadius.circular(21),
        ),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _sectionBadge('SPECIAL MOMENTS', terracotta),
                  const SizedBox(height: 9),
                  Text(
                    'Celebrate every season!',
                    style: GoogleFonts.nunito(
                      fontSize: 17,
                      color: dark,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Discover festival crafts, themed stories and special activities.',
                    style: GoogleFonts.nunito(
                      fontSize: 11,
                      color: dark.withValues(alpha: 0.75),
                    ),
                  ),
                  const SizedBox(height: 9),
                  GestureDetector(
                    onTap: () =>
                        _showMessage('Seasonal activities are coming soon!'),
                    child: Text(
                      'Discover celebrations →',
                      style: GoogleFonts.nunito(
                        color: terracotta,
                        fontWeight: FontWeight.w900,
                        fontSize: 11,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 10),
            const Icon(Icons.celebration_rounded, size: 75, color: terracotta),
          ],
        ),
      ),
    );
  }

  // CHILD PROFILE

  Widget _buildChildProfileCard() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 25),
      child: Container(
        padding: const EdgeInsets.all(18),
        decoration: BoxDecoration(
          color: const Color(0xFFE5EEE8),
          borderRadius: BorderRadius.circular(22),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(11),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.child_care_rounded,
                    color: teal,
                    size: 27,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Your Little Ones',
                        style: GoogleFonts.nunito(
                          color: dark,
                          fontSize: 17,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      Text(
                        'Manage your children’s profiles',
                        style: GoogleFonts.nunito(
                          color: dark.withOpacity(0.7),
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 18),
            StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
              stream: _childService.getChildren(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(15),
                      child: CircularProgressIndicator(color: teal),
                    ),
                  );
                }

                if (snapshot.hasError) {
                  return Text(
                    'Unable to load child profiles. Please try again.',
                    style: GoogleFonts.nunito(color: dark, fontSize: 12),
                  );
                }

                final children = snapshot.data?.docs ?? [];

                if (children.isEmpty) {
                  return Padding(
                    padding: const EdgeInsets.symmetric(vertical: 12),
                    child: Center(
                      child: Column(
                        children: [
                          const Icon(Icons.face_rounded, size: 42, color: teal),
                          const SizedBox(height: 8),
                          Text(
                            'No child profiles yet!',
                            style: GoogleFonts.nunito(
                              color: dark,
                              fontWeight: FontWeight.w800,
                              fontSize: 14,
                            ),
                          ),
                          Text(
                            'Add your little one to get started.',
                            style: GoogleFonts.nunito(
                              color: dark.withOpacity(0.7),
                              fontSize: 11,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return Column(
                  children: children.map((document) {
                    final child = document.data();
                    final name = child['name']?.toString() ?? 'Child';
                    final age = child['age']?.toString() ?? '';

                    return Container(
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(10),
                            decoration: BoxDecoration(
                              color: const Color(0xFFFFE8C7),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.face_rounded,
                              color: Color(0xFFBA6D4D),
                              size: 25,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  name,
                                  style: GoogleFonts.nunito(
                                    color: dark,
                                    fontSize: 14,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                Text(
                                  'Age: $age years',
                                  style: GoogleFonts.nunito(
                                    color: dark.withOpacity(0.7),
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => ChildProfileScreen(),
                                ),
                              );
                            },
                            icon: const Icon(
                              Icons.edit_rounded,
                              color: teal,
                              size: 20,
                            ),
                          ),
                        ],
                      ),
                    );
                  }).toList(),
                );
              },
            ),
            const SizedBox(height: 10),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ChildProfileScreen(),
                    ),
                  );
                },
                icon: const Icon(Icons.add_rounded),
                label: Text(
                  'Add Child Profile',
                  style: GoogleFonts.nunito(
                    fontWeight: FontWeight.w900,
                    fontSize: 13,
                  ),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: teal,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  padding: const EdgeInsets.symmetric(vertical: 13),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(13),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // PARENT WORKSPACE

  Widget _buildParentWorkspace() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionTitle(
            'Your WonderSpace',
            'Everything you need in one place.',
          ),
          const SizedBox(height: 12),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Expanded(
                  child: _workspaceCard(
                    title: 'Favourites',
                    subtitle: 'Saved ideas',
                    icon: Icons.favorite_rounded,
                    color: const Color(0xFFF5E5DE),
                    iconColor: terracotta,
                    onTap: () {
                      if (widget.onFavoritesTap != null) {
                        widget.onFavoritesTap!();
                      } else {
                        _showMessage(
                          '${favorites.length} activities saved in this session.',
                        );
                      }
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _workspaceCard(
                    title: 'Planner',
                    subtitle: 'Plan playtime',
                    icon: Icons.calendar_month_rounded,
                    color: const Color(0xFFE5EEE8),
                    iconColor: teal,
                    onTap: () {
                      if (widget.onPlannerTap != null) {
                        widget.onPlannerTap!();
                      } else {
                        _showMessage('Planner page is not connected yet.');
                      }
                    },
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _workspaceCard(
                    title: 'Activities',
                    subtitle: 'Manage ideas',
                    icon: Icons.auto_stories_rounded,
                    color: const Color(0xFFF3EBD8),
                    iconColor: mustard,
                    onTap: () {
                      if (widget.onActivityManagementTap != null) {
                        widget.onActivityManagementTap!();
                      } else {
                        _showMessage(
                          'Activity management is not connected yet.',
                        );
                      }
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _workspaceCard({
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required Color iconColor,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 13),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(17),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.all(9),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: iconColor, size: 21),
            ),
            const SizedBox(height: 9),
            Text(
              title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.nunito(
                color: dark,
                fontSize: 13,
                fontWeight: FontWeight.w900,
              ),
            ),
            Text(
              subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.nunito(color: Colors.black54, fontSize: 9),
            ),
          ],
        ),
      ),
    );
  }

  // JOURNEY

  Widget _buildJourneySection() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 25),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
          color: const Color(0xFFE5EEE8),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            Container(
              height: 65,
              width: 65,
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: 0.7),
                borderRadius: BorderRadius.circular(18),
              ),
              child: const Icon(Icons.eco_rounded, color: teal, size: 38),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Your little one’s journey 🌱',
                    style: GoogleFonts.nunito(
                      color: dark,
                      fontSize: 16,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Every story, creation and game is a new little achievement.',
                    style: GoogleFonts.nunito(
                      color: dark.withValues(alpha: 0.7),
                      fontSize: 11,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    'Progress tracking coming soon',
                    style: GoogleFonts.nunito(
                      color: teal,
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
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

  // PARENT TIP

  Widget _buildParentTip() {
    final tip = parentTips[DateTime.now().day % parentTips.length];

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
      child: Container(
        padding: const EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: const Color(0xFFF3EBD8),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.lightbulb_rounded, color: mustard, size: 21),
                const SizedBox(width: 7),
                Text(
                  'A little wisdom for parents',
                  style: GoogleFonts.nunito(
                    color: dark,
                    fontSize: 16,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 11),
            Row(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(13),
                  child: _activityImage(tip.image, width: 88, height: 85),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        tip.title,
                        style: GoogleFonts.nunito(
                          color: dark,
                          fontSize: 14,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        tip.description,
                        style: GoogleFonts.nunito(
                          color: dark.withValues(alpha: 0.7),
                          fontSize: 11,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // BOTTOM NAVIGATION

  Widget _buildBottomNavigation() {
    final items = [
      _NavItem(Icons.home_rounded, 'Home'),
      _NavItem(Icons.explore_rounded, 'Explore'),
      _NavItem(Icons.favorite_rounded, 'Favourites'),
      _NavItem(Icons.calendar_month_rounded, 'Planner'),
      _NavItem(Icons.person_rounded, 'Profile'),
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: dark.withValues(alpha: 0.08),
            blurRadius: 15,
            offset: const Offset(0, -3),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(items.length, (index) {
              final item = items[index];
              final selected = selectedNav == index;

              return GestureDetector(
                onTap: () => _openNavigation(index),
                behavior: HitTestBehavior.opaque,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: EdgeInsets.symmetric(
                    horizontal: selected ? 12 : 8,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color: selected
                        ? teal.withValues(alpha: 0.13)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        item.icon,
                        color: selected ? teal : Colors.grey.shade500,
                        size: 22,
                      ),
                      const SizedBox(height: 3),
                      Text(
                        item.label,
                        style: GoogleFonts.nunito(
                          fontSize: 9,
                          color: selected ? teal : Colors.grey.shade600,
                          fontWeight: selected
                              ? FontWeight.w900
                              : FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }

  // REUSABLE WIDGETS

  Widget _sectionTitle(String title, String subtitle) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: GoogleFonts.nunito(
              fontSize: 20,
              fontWeight: FontWeight.w900,
              color: dark,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            subtitle,
            style: GoogleFonts.nunito(
              color: Colors.black54,
              fontSize: 11,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _activityImage(
      String path, {
        required double width,
        required double height,
      }) {
    return Image.asset(
      path,
      width: width,
      height: height,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) {
        return Container(
          width: width,
          height: height,
          color: const Color(0xFFE5EEE8),
          child: const Icon(Icons.auto_awesome_rounded, color: teal, size: 32),
        );
      },
    );
  }
}

// DATA MODELS

class Activity {
  final String title;
  final String category;
  final String age;
  final String duration;
  final String image;
  final String description;
  final Color color;
  final bool isPopular;
  final bool isNew;
  final String type;
  final String materials;

  const Activity({
    required this.title,
    required this.category,
    required this.age,
    required this.duration,
    required this.image,
    required this.description,
    required this.color,
    this.isPopular = false,
    this.isNew = false,
    this.type = 'Indoor',
    this.materials = 'Nothing needed',
  });
}

class _Category {
  final String title;
  final String subtitle;
  final String image;
  final Color color;
  final IconData icon;

  const _Category({
    required this.title,
    required this.subtitle,
    required this.image,
    required this.color,
    required this.icon,
  });
}

class _Adventure {
  final String title;
  final String subtitle;
  final String image;
  final Color color;
  final String type;

  const _Adventure({
    required this.title,
    required this.subtitle,
    required this.image,
    required this.color,
    required this.type,
  });
}

class _Challenge {
  final String title;
  final String subtitle;
  final String duration;
  final IconData icon;
  final Color color;

  const _Challenge({
    required this.title,
    required this.subtitle,
    required this.duration,
    required this.icon,
    required this.color,
  });
}

class _ParentTip {
  final String title;
  final String description;
  final String image;

  const _ParentTip({
    required this.title,
    required this.description,
    required this.image,
  });
}

class _NavItem {
  final IconData icon;
  final String label;

  const _NavItem(this.icon, this.label);
}
