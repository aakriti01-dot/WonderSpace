import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

/// Values selected in the Activity Filter Frontend.
///
/// A null value means that the user has not restricted that category.
class ActivityFilterSelection {
  final int? minAge;
  final int? maxAge;
  final String? activityType;
  final String? playerType;

  const ActivityFilterSelection({
    this.minAge,
    this.maxAge,
    this.activityType,
    this.playerType,
  });

  bool get hasFilters =>
      minAge != null ||
      maxAge != null ||
      activityType != null ||
      playerType != null;
}

class ActivityFilterPanel extends StatefulWidget {
  final ValueChanged<ActivityFilterSelection> onChanged;

  const ActivityFilterPanel({super.key, required this.onChanged});

  @override
  State<ActivityFilterPanel> createState() => _ActivityFilterPanelState();
}

class _ActivityFilterPanelState extends State<ActivityFilterPanel> {
  static const Color ink = Color(0xFF403A50);
  static const Color muted = Color(0xFF817B8D);
  static const Color purple = Color(0xFF8065C9);
  static const Color lavender = Color(0xFFF0EBFF);
  static const Color mint = Color(0xFFE7F6EF);
  static const Color peach = Color(0xFFFFF0E4);
  static const Color pink = Color(0xFFFFEAF1);

  int? _minAge;
  int? _maxAge;
  String? _activityType;
  String? _playerType;

  bool get _hasFilters =>
      _minAge != null ||
      _maxAge != null ||
      _activityType != null ||
      _playerType != null;

  void _notifyChanges() {
    widget.onChanged(
      ActivityFilterSelection(
        minAge: _minAge,
        maxAge: _maxAge,
        activityType: _activityType,
        playerType: _playerType,
      ),
    );
  }

  void _selectAge(int? min, int? max) {
    setState(() {
      _minAge = min;
      _maxAge = max;
    });
    _notifyChanges();
  }

  void _selectActivityType(String type) {
    setState(() {
      _activityType = _activityType == type ? null : type;
    });
    _notifyChanges();
  }

  void _selectPlayerType(String type) {
    setState(() {
      _playerType = _playerType == type ? null : type;
    });
    _notifyChanges();
  }

  void _clearFilters() {
    setState(() {
      _minAge = null;
      _maxAge = null;
      _activityType = null;
      _playerType = null;
    });
    _notifyChanges();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFCFF),
        borderRadius: BorderRadius.circular(26),
        border: Border.all(color: purple.withValues(alpha: 0.13)),
        boxShadow: [
          BoxShadow(
            color: purple.withValues(alpha: 0.07),
            blurRadius: 20,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildHeader(),
          const SizedBox(height: 22),
          _buildSectionTitle(
            emoji: '🎂',
            title: 'How old are you?',
            subtitle: 'Choose the age group that fits you.',
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 9,
            runSpacing: 9,
            children: [
              _buildAgeChip(
                label: 'Any age',
                emoji: '🌈',
                min: null,
                max: null,
                selected: _minAge == null && _maxAge == null,
              ),
              _buildAgeChip(
                label: '3–5 years',
                emoji: '🌼',
                min: 3,
                max: 5,
                selected: _minAge == 3 && _maxAge == 5,
              ),
              _buildAgeChip(
                label: '6–8 years',
                emoji: '🦋',
                min: 6,
                max: 8,
                selected: _minAge == 6 && _maxAge == 8,
              ),
              _buildAgeChip(
                label: '9–12 years',
                emoji: '⭐',
                min: 9,
                max: 12,
                selected: _minAge == 9 && _maxAge == 12,
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildSectionTitle(
            emoji: '🌳',
            title: 'Where do you want to play?',
            subtitle: 'Pick your favorite place.',
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildOptionCard(
                  emoji: '🏡',
                  title: 'Indoor',
                  subtitle: 'Cozy fun!',
                  selected: _activityType == 'Indoor',
                  color: lavender,
                  onTap: () => _selectActivityType('Indoor'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildOptionCard(
                  emoji: '🌻',
                  title: 'Outdoor',
                  subtitle: 'Fresh air fun!',
                  selected: _activityType == 'Outdoor',
                  color: mint,
                  onTap: () => _selectActivityType('Outdoor'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          _buildSectionTitle(
            emoji: '🧸',
            title: "Who's joining the fun?",
            subtitle: 'Play your way!',
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _buildOptionCard(
                  emoji: '🧒',
                  title: 'Solo',
                  subtitle: 'Just me!',
                  selected: _playerType == 'Solo',
                  color: peach,
                  onTap: () => _selectPlayerType('Solo'),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildOptionCard(
                  emoji: '👧👦',
                  title: 'Group',
                  subtitle: 'Friends together!',
                  selected: _playerType == 'Group',
                  color: pink,
                  onTap: () => _selectPlayerType('Group'),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          _buildBottomRow(),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFF0EAFE), Color(0xFFFFEEF3), Color(0xFFFFF3E7)],
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const Text('✨', style: TextStyle(fontSize: 28)),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Let's find your fun!",
                  style: GoogleFonts.nunito(
                    fontSize: 19,
                    fontWeight: FontWeight.w900,
                    color: ink,
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  'Pick what makes you happy! 🌈',
                  style: GoogleFonts.nunito(
                    fontSize: 12,
                    fontWeight: FontWeight.w700,
                    color: muted,
                  ),
                ),
              ],
            ),
          ),
          const Text('🎈', style: TextStyle(fontSize: 27)),
        ],
      ),
    );
  }

  Widget _buildSectionTitle({
    required String emoji,
    required String title,
    required String subtitle,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(emoji, style: const TextStyle(fontSize: 23)),
        const SizedBox(width: 9),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: GoogleFonts.nunito(
                  fontSize: 15,
                  fontWeight: FontWeight.w900,
                  color: ink,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: GoogleFonts.nunito(
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: muted,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAgeChip({
    required String label,
    required String emoji,
    required int? min,
    required int? max,
    required bool selected,
  }) {
    return Material(
      color: selected ? purple : lavender,
      borderRadius: BorderRadius.circular(30),
      child: InkWell(
        borderRadius: BorderRadius.circular(30),
        onTap: () => _selectAge(min, max),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 11),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30),
            border: Border.all(
              color: selected ? purple : purple.withValues(alpha: 0.12),
              width: selected ? 1.5 : 1,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(emoji, style: const TextStyle(fontSize: 15)),
              const SizedBox(width: 6),
              Text(
                label,
                style: GoogleFonts.nunito(
                  fontSize: 12,
                  fontWeight: FontWeight.w800,
                  color: selected ? Colors.white : ink,
                ),
              ),
              if (selected) ...[
                const SizedBox(width: 5),
                const Icon(
                  Icons.check_circle_rounded,
                  color: Colors.white,
                  size: 15,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildOptionCard({
    required String emoji,
    required String title,
    required String subtitle,
    required bool selected,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Material(
      color: selected ? color : Colors.white,
      borderRadius: BorderRadius.circular(19),
      child: InkWell(
        borderRadius: BorderRadius.circular(19),
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 15),
          decoration: BoxDecoration(
            color: selected ? color : Colors.white,
            borderRadius: BorderRadius.circular(19),
            border: Border.all(
              color: selected ? purple : purple.withValues(alpha: 0.13),
              width: selected ? 1.7 : 1,
            ),
          ),
          child: Column(
            children: [
              Text(emoji, style: const TextStyle(fontSize: 30)),
              const SizedBox(height: 7),
              Text(
                title,
                style: GoogleFonts.nunito(
                  fontSize: 14,
                  fontWeight: FontWeight.w900,
                  color: ink,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: GoogleFonts.nunito(
                  fontSize: 10,
                  fontWeight: FontWeight.w600,
                  color: muted,
                ),
              ),
              if (selected) ...[
                const SizedBox(height: 7),
                const Icon(Icons.check_circle_rounded, color: purple, size: 17),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildBottomRow() {
    return Row(
      children: [
        const Expanded(
          child: Text(
            'A little choice, a big adventure! 💫',
            style: TextStyle(
              color: muted,
              fontSize: 10,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        TextButton.icon(
          onPressed: _hasFilters ? _clearFilters : null,
          icon: const Icon(Icons.refresh_rounded, size: 17),
          label: const Text('Clear all'),
          style: TextButton.styleFrom(
            foregroundColor: purple,
            textStyle: GoogleFonts.nunito(
              fontSize: 12,
              fontWeight: FontWeight.w900,
            ),
          ),
        ),
      ],
    );
  }
}
