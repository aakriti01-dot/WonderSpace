import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

import 'activity_details_screen.dart';
import '../widgets/activity_search_field.dart';
import '../widgets/activity_filter_panel.dart';

class Activity {
  final String title;
  final String description;
  final String imageUrl;
  final int minAge;
  final int maxAge;
  final String duration;
  final String activityType;
  final List<String> playerTypes;
  final List<String> materials;
  final List<String> instructions;
  final List<String> tags;
  final IconData icon;
  final String library;
  final String? relatedTitle;
  final int minPlayers;
  final int maxPlayers;

  const Activity({
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.minAge,
    required this.maxAge,
    required this.duration,
    required this.activityType,
    required this.playerTypes,
    required this.materials,
    required this.instructions,
    required this.tags,
    required this.icon,
    this.library = '',
    this.relatedTitle,
    this.minPlayers = 1,
    this.maxPlayers = 1,
  });
}

class ActivityLibraryScreen extends StatefulWidget {
  const ActivityLibraryScreen({super.key});

  @override
  State<ActivityLibraryScreen> createState() => _ActivityLibraryScreenState();
}

class _ActivityLibraryScreenState extends State<ActivityLibraryScreen> {
  static const Color cream = Color(0xFFFAF7F2);
  static const Color teal = Color(0xFF5D8A85);
  static const Color terracotta = Color(0xFFBA6D4D);
  static const Color darkText = Color(0xFF3D3935);
  static const Color lightText = Color(0xFF817A72);
  static const Color yellow = Color(0xFFFFE6A8);
  static const Color lavender = Color(0xFFE9E0FA);
  static const Color mint = Color(0xFFDCEFE7);
  static const Color pink = Color(0xFFF9DFDC);

  String _searchQuery = '';
  ActivityFilterSelection _filterSelection = const ActivityFilterSelection();

  // Local frontend data. Real activity records will be added separately.
  final List<Activity> _activities = [];

  String _normalize(String value) =>
      value.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');

  bool _matchesSearch(Activity activity) {
    final query = _normalize(_searchQuery);
    if (query.isEmpty) return true;

    final searchableText = _normalize(
      [
        activity.title,
        activity.description,
        activity.library,
        ...activity.tags,
        ...activity.materials,
        ...activity.instructions,
      ].join(' '),
    );

    return searchableText.contains(query);
  }

  bool _matchesAge(Activity activity) {
    final minAge = _filterSelection.minAge;
    final maxAge = _filterSelection.maxAge;

    if (minAge == null || maxAge == null) return true;

    return activity.minAge <= maxAge && activity.maxAge >= minAge;
  }

  bool _matchesActivityType(Activity activity) {
    final selectedType = _filterSelection.activityType;
    if (selectedType == null) return true;

    return activity.activityType == selectedType ||
        activity.activityType == 'Both';
  }

  bool _matchesPlayerType(Activity activity) {
    final selectedPlayerType = _filterSelection.playerType;
    if (selectedPlayerType == null) return true;

    return activity.playerTypes.contains(selectedPlayerType);
  }

  List<Activity> get _filteredActivities {
    return _activities.where((activity) {
      return _matchesSearch(activity) &&
          _matchesAge(activity) &&
          _matchesActivityType(activity) &&
          _matchesPlayerType(activity);
    }).toList();
  }

  void _clearFilters() {
    setState(() {
      _filterSelection = const ActivityFilterSelection();
    });
  }

  @override
  Widget build(BuildContext context) {
    final activities = _filteredActivities;

    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        backgroundColor: cream,
        elevation: 0,
        centerTitle: false,
        title: Text(
          'WonderSpace',
          style: GoogleFonts.fredoka(
            color: darkText,
            fontSize: 26,
            fontWeight: FontWeight.w600,
          ),
        ),
        iconTheme: const IconThemeData(color: darkText),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildWelcomeBanner(),
              const SizedBox(height: 23),
              ActivitySearchField(
                onChanged: (value) {
                  setState(() => _searchQuery = value);
                },
                hintText: 'Search fun activities...',
              ),
              const SizedBox(height: 24),
              ActivityFilterPanel(
                onChanged: (selection) {
                  setState(() => _filterSelection = selection);
                },
              ),
              const SizedBox(height: 25),
              _buildResultsHeader(activities.length),
              const SizedBox(height: 15),
              if (activities.isEmpty)
                _buildEmptyState()
              else
                ...activities.map(
                  (activity) => Padding(
                    padding: const EdgeInsets.only(bottom: 15),
                    child: _buildActivityCard(activity),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildWelcomeBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF75A69B), Color(0xFF4E8178)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Stack(
        children: [
          Positioned(
            right: 5,
            top: 0,
            child: Icon(
              Icons.star_rounded,
              color: Colors.white.withValues(alpha: 0.35),
              size: 35,
            ),
          ),
          Positioned(
            right: 55,
            bottom: 0,
            child: Icon(
              Icons.cloud_rounded,
              color: Colors.white.withValues(alpha: 0.22),
              size: 45,
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.20),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  'LET’S PLAY & LEARN',
                  style: GoogleFonts.nunito(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'Discover something\nwonderful! ✨',
                style: GoogleFonts.fredoka(
                  color: Colors.white,
                  fontSize: 27,
                  height: 1.15,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 9),
              SizedBox(
                width: 240,
                child: Text(
                  'Explore, create, imagine and have fun every day!',
                  style: GoogleFonts.nunito(
                    color: Colors.white.withValues(alpha: 0.95),
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  const Icon(
                    Icons.favorite_rounded,
                    color: Color(0xFFFFE6A8),
                    size: 17,
                  ),
                  const SizedBox(width: 6),
                  Text(
                    'Little ideas, big adventures!',
                    style: GoogleFonts.nunito(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildResultsHeader(int count) {
    return Row(
      children: [
        Expanded(
          child: Text(
            'Activities to explore ✨',
            style: GoogleFonts.fredoka(
              fontSize: 21,
              color: darkText,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          decoration: BoxDecoration(
            color: yellow,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Text(
            '$count found',
            style: GoogleFonts.nunito(
              color: darkText,
              fontSize: 11,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ],
    );
  }

  Color _activityColor(Activity activity) {
    switch (activity.title) {
      case 'Creative Painting':
        return lavender;
      case 'Nature Treasure Hunt':
        return mint;
      case 'Paper Craft Fun':
        return pink;
      case 'Balloon Challenge':
        return yellow;
      case 'Story Time':
        return const Color(0xFFE1EAF9);
      default:
        return const Color(0xFFF8E6C9);
    }
  }

  Color _activityAccent(Activity activity) {
    switch (activity.title) {
      case 'Creative Painting':
        return const Color(0xFF8870B8);
      case 'Nature Treasure Hunt':
        return const Color(0xFF548C68);
      case 'Paper Craft Fun':
        return const Color(0xFFC66F82);
      case 'Balloon Challenge':
        return const Color(0xFFBD8A35);
      case 'Story Time':
        return const Color(0xFF6485B6);
      default:
        return terracotta;
    }
  }

  Widget _buildActivityCard(Activity activity) {
    final accent = _activityAccent(activity);

    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(22),
      child: InkWell(
        borderRadius: BorderRadius.circular(22),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ActivityDetailsScreen(
                title: activity.title,
                description: activity.description,
                imageUrl: activity.imageUrl,
                ageRange: '${activity.minAge}–${activity.maxAge} years',
                duration: activity.duration,
                activityType: activity.activityType,
                playerType: activity.playerTypes.join(' / '),
                materials: activity.materials,
                instructions: activity.instructions,
              ),
            ),
          );
        },
        child: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            border: Border.all(color: accent.withValues(alpha: 0.16)),
            boxShadow: [
              BoxShadow(
                color: darkText.withValues(alpha: 0.035),
                blurRadius: 10,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            children: [
              _buildActivityImage(activity),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      activity.title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.fredoka(
                        color: darkText,
                        fontSize: 17,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      activity.description,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: GoogleFonts.nunito(
                        color: lightText,
                        fontSize: 11,
                        height: 1.4,
                      ),
                    ),
                    const SizedBox(height: 9),
                    Wrap(
                      spacing: 5,
                      runSpacing: 5,
                      children: [
                        _buildSmallTag(
                          Icons.cake_rounded,
                          '${activity.minAge}–${activity.maxAge} yrs',
                        ),
                        _buildSmallTag(
                          Icons.schedule_rounded,
                          activity.duration,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(
                          activity.activityType == 'Indoor'
                              ? Icons.home_rounded
                              : Icons.park_rounded,
                          color: accent,
                          size: 15,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          activity.activityType,
                          style: GoogleFonts.nunito(
                            color: accent,
                            fontSize: 11,
                            fontWeight: FontWeight.w900,
                          ),
                        ),
                        const Spacer(),
                        Icon(
                          Icons.arrow_circle_right_rounded,
                          color: accent,
                          size: 23,
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActivityImage(Activity activity) {
    if (activity.imageUrl.isNotEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(17),
        child: Image.network(
          activity.imageUrl,
          width: 105,
          height: 125,
          fit: BoxFit.cover,
          errorBuilder: (_, _, _) => _buildImagePlaceholder(activity),
        ),
      );
    }

    return _buildImagePlaceholder(activity);
  }

  Widget _buildImagePlaceholder(Activity activity) {
    final accent = _activityAccent(activity);

    return Container(
      width: 105,
      height: 125,
      decoration: BoxDecoration(
        color: _activityColor(activity),
        borderRadius: BorderRadius.circular(17),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 7,
            right: 8,
            child: Icon(
              Icons.star_rounded,
              color: accent.withValues(alpha: 0.35),
              size: 22,
            ),
          ),
          Positioned(
            bottom: 7,
            left: 8,
            child: Icon(
              Icons.circle,
              color: accent.withValues(alpha: 0.16),
              size: 15,
            ),
          ),
          Icon(activity.icon, size: 48, color: accent),
        ],
      ),
    );
  }

  Widget _buildSmallTag(IconData icon, String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
      decoration: BoxDecoration(
        color: cream,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 11, color: terracotta),
          const SizedBox(width: 3),
          Text(
            label,
            style: GoogleFonts.nunito(
              color: darkText,
              fontSize: 9,
              fontWeight: FontWeight.w800,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 35),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(23),
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: lavender,
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.search_off_rounded,
              size: 48,
              color: Color(0xFF8870B8),
            ),
          ),
          const SizedBox(height: 15),
          Text(
            'Oops! Nothing found',
            style: GoogleFonts.fredoka(
              fontSize: 22,
              color: darkText,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 7),
          Text(
            'Try another search, clear your filters, or tap × to clear your search.',
            textAlign: TextAlign.center,
            style: GoogleFonts.nunito(
              fontSize: 13,
              color: lightText,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 18),
          ElevatedButton.icon(
            onPressed: _clearFilters,
            icon: const Icon(Icons.refresh_rounded),
            label: Text(
              'Clear filters',
              style: GoogleFonts.nunito(fontWeight: FontWeight.w900),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: teal,
              foregroundColor: Colors.white,
              elevation: 0,
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
