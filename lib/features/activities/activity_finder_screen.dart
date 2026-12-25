import 'package:flutter/material.dart';

import 'activity_eligibility.dart';

const _ink = Color(0xFF274541);
const _teal = Color(0xFF5D8A85);
const _cream = Color(0xFFFAF7F2);
const _line = Color(0xFFE5DED1);

class ActivityFinderScreen extends StatefulWidget {
  const ActivityFinderScreen({
    super.key,
    required this.activities,
    this.onSignOut,
  });

  final List<Map<String, Object?>> activities;
  final VoidCallback? onSignOut;

  @override
  State<ActivityFinderScreen> createState() => _ActivityFinderScreenState();
}

class _ActivityFinderScreenState extends State<ActivityFinderScreen> {
  int _age = 7;
  int _minutes = 15;
  int _players = 2;
  bool _noEquipment = false;

  ActivityRequirements _requirements({bool includeTime = true}) =>
      ActivityRequirements(
        age: _age,
        maxMinutes: includeTime ? _minutes : null,
        groupSize: _players,
        availableMaterials: _noEquipment ? const <String>{} : null,
      );

  Future<void> _choose(
    String title,
    Iterable<int> values,
    int current,
    String Function(int) label,
    ValueChanged<int> apply,
  ) async {
    final selected = await showModalBottomSheet<int>(
      context: context,
      showDragHandle: true,
      builder: (sheet) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            ListTile(
              title: Text(title, style: Theme.of(sheet).textTheme.titleLarge),
            ),
            for (final value in values)
              ListTile(
                title: Text(label(value)),
                trailing: current == value
                    ? const Icon(Icons.check_rounded)
                    : null,
                onTap: () => Navigator.pop(sheet, value),
              ),
          ],
        ),
      ),
    );
    if (mounted && selected != null) setState(() => apply(selected));
  }

  void _reviewTime() => _choose(
    'Time available',
    [5, 10, 15, 20, 30, 45, 60],
    _minutes,
    (value) => '$value minutes',
    (value) => _minutes = value,
  );

  Future<void> _reviewFilters() async {
    final choice = await showModalBottomSheet<String>(
      context: context,
      showDragHandle: true,
      builder: (sheet) => SafeArea(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (final label in ['Age', 'Time', 'Players', 'Equipment'])
              ListTile(
                title: Text(label),
                onTap: () => Navigator.pop(sheet, label),
              ),
          ],
        ),
      ),
    );
    if (!mounted) return;
    switch (choice) {
      case 'Age':
        _reviewAge();
      case 'Time':
        _reviewTime();
      case 'Players':
        _reviewPlayers();
      case 'Equipment':
        setState(() => _noEquipment = !_noEquipment);
    }
  }

  void _reviewAge() => _choose(
    'Child’s age',
    List.generate(10, (index) => index + 3),
    _age,
    (value) => 'Age $value',
    (value) => _age = value,
  );

  void _reviewPlayers() => _choose(
    'Number of players',
    List.generate(12, (index) => index + 1),
    _players,
    (value) => '$value players',
    (value) => _players = value,
  );

  @override
  Widget build(BuildContext context) {
    final validTitles = widget.activities.where((row) {
      final title = row['title'];
      return title is String && title.trim().isNotEmpty;
    });
    final matches = rankEligibleActivities(
      validTitles,
      requirements: _requirements(),
      metadata: (row) => row,
      score: (row) => row['minutes'] as int,
    );

    int? suggestion;
    if (matches.isEmpty) {
      final withoutTime = _requirements(includeTime: false);
      for (final row in validTitles) {
        final minutes = row['minutes'];
        if (minutes is int &&
            minutes > _minutes &&
            (suggestion == null || minutes < suggestion) &&
            activityFailures(row, withoutTime).isEmpty) {
          suggestion = minutes;
        }
      }
    }

    final nextTime = suggestion;
    final text = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: _cream,
      appBar: AppBar(
        backgroundColor: _cream,
        title: const Text('Activity Finder'),
        actions: [
          if (widget.onSignOut != null)
            IconButton(
              onPressed: widget.onSignOut,
              tooltip: 'Sign out',
              icon: const Icon(Icons.logout_rounded),
            ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 24),
              children: [
                Wrap(
                  spacing: 7,
                  runSpacing: 7,
                  children: [
                    ActionChip(
                      avatar: const Icon(
                        Icons.eco_outlined,
                        size: 16,
                        color: Color(0xFF647D63),
                      ),
                      label: Text('Age $_age'),
                      onPressed: _reviewAge,
                    ),
                    ActionChip(
                      avatar: const Icon(
                        Icons.auto_awesome_rounded,
                        size: 15,
                        color: Color(0xFF9A743B),
                      ),
                      label: Text('Up to $_minutes min'),
                      onPressed: _reviewTime,
                    ),
                    ActionChip(
                      avatar: const Icon(
                        Icons.menu_book_outlined,
                        size: 16,
                        color: Color(0xFF7C6B89),
                      ),
                      label: Text(
                        '$_players ${_players == 1 ? 'player' : 'players'}',
                      ),
                      onPressed: _reviewPlayers,
                    ),
                    FilterChip(
                      label: const Text('No equipment'),
                      selected: _noEquipment,
                      selectedColor: const Color(0xFFE6EFE6),
                      onSelected: (value) =>
                          setState(() => _noEquipment = value),
                    ),
                  ],
                ),
                const SizedBox(height: 18),
                if (matches.isEmpty)
                  Card(
                    color: const Color(0xFFFBF4E6),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(22),
                      side: const BorderSide(color: _line),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(18),
                      child: Column(
                        children: [
                          const Icon(
                            Icons.explore_outlined,
                            size: 31,
                            color: _teal,
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'No activities match yet',
                            textAlign: TextAlign.center,
                            style: text.titleLarge?.copyWith(color: _ink),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            nextTime == null
                                ? 'Review your filters to find an activity that fits.'
                                : 'A little more time could open up more activities.',
                            textAlign: TextAlign.center,
                          ),
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 8,
                            runSpacing: 4,
                            alignment: WrapAlignment.center,
                            children: [
                              if (nextTime != null)
                                FilledButton(
                                  onPressed: () =>
                                      setState(() => _minutes = nextTime),
                                  child: Text('Try $nextTime minutes'),
                                ),
                              OutlinedButton(
                                onPressed: _reviewFilters,
                                child: const Text('Review filters'),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  )
                else ...[
                  Text(
                    '${matches.length} ${matches.length == 1 ? 'activity fits' : 'activities fit'}',
                    style: text.titleLarge?.copyWith(color: _ink),
                  ),
                  const SizedBox(height: 9),
                  LayoutBuilder(
                    builder: (context, bounds) {
                      final twoAcross =
                          bounds.maxWidth >= 328 &&
                          MediaQuery.textScalerOf(context).scale(14) <= 18.2;
                      final width = twoAcross
                          ? (bounds.maxWidth - 10) / 2
                          : bounds.maxWidth;
                      return Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          for (final (index, row) in matches.indexed)
                            SizedBox(
                              key: ValueKey(
                                '${row['id'] ?? row['title']}/$_age/$_minutes/$_players/$_noEquipment',
                              ),
                              width: width,
                              child: _ActivityCard(row: row, index: index),
                            ),
                        ],
                      );
                    },
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ActivityCard extends StatelessWidget {
  const _ActivityCard({required this.row, required this.index});
  final Map<String, Object?> row;
  final int index;

  @override
  Widget build(BuildContext context) {
    final title = row['title'] as String;
    final minutes = row['minutes'];
    const art = {
      'Freeze Dance': 'freeze-dance',
      'Sock Toss': 'sock-toss',
      'Nature Colour Hunt': 'nature-colour-hunt',
      'Shadow Tag': 'shadow-tag',
      'Story Charades': 'story-charades',
      'Leaf Rubbings': 'leaf-rubbings',
      'Paper Chain Craft': 'paper-chain',
    };
    final symbol = switch (row['library']) {
      'story' => Icons.menu_book_outlined,
      'creative' => Icons.auto_awesome_rounded,
      _ => Icons.eco_outlined,
    };
    const colors = [Color(0xFFE6EFE6), Color(0xFFFAEDD5), Color(0xFFEDE7F2)];
    final accent = colors[index % colors.length];
    final setting = switch (row['setting']) {
      'indoor' => 'Indoors',
      'outdoor' => 'Outdoors',
      'either' => 'Any setting',
      _ => 'Setting unspecified',
    };
    final text = Theme.of(context).textTheme;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    return TweenAnimationBuilder<double>(
      tween: Tween(begin: reduceMotion ? 1.0 : 0.0, end: 1.0),
      duration: reduceMotion
          ? Duration.zero
          : Duration(milliseconds: 250 + (index % 6) * 25),
      builder: (_, value, child) => Opacity(
        opacity: value,
        child: Transform.translate(
          offset: Offset(0, 8 * (1 - value)),
          child: child,
        ),
      ),
      child: Card(
        margin: EdgeInsets.zero,
        color: Colors.white,
        elevation: 0,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: _line),
        ),
        child: InkWell(
          onTap: () => showModalBottomSheet<void>(
            context: context,
            showDragHandle: true,
            builder: (sheet) => SafeArea(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: Theme.of(sheet).textTheme.titleLarge),
                    const SizedBox(height: 8),
                    Text('${minutes ?? '?'} min | $setting'),
                    const SizedBox(height: 8),
                    Text(switch (essentialActivityMaterials(row)) {
                      null => 'Equipment information is unavailable.',
                      [] => 'No equipment needed.',
                      final items => 'You’ll need: ${items.join(', ')}',
                    }),
                    const SizedBox(height: 8),
                    if (row['instructions'] case final String instructions)
                      if (instructions.trim().isNotEmpty) Text(instructions),
                  ],
                ),
              ),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(9),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: Stack(
                    children: [
                      AspectRatio(
                        aspectRatio: 1.65,
                        child: Image.asset(
                          'assets/activity_cards/${art[title] ?? 'play-zone'}.webp',
                          fit: BoxFit.cover,
                          excludeFromSemantics: true,
                          errorBuilder: (_, error, stack) => ColoredBox(
                            color: accent,
                            child: Icon(symbol, color: _teal),
                          ),
                        ),
                      ),
                      PositionedDirectional(
                        top: 5,
                        end: 5,
                        child: ExcludeSemantics(
                          child: CircleAvatar(
                            radius: 12,
                            backgroundColor: accent,
                            child: Icon(
                              symbol,
                              size: 14,
                              color: const Color(0xFF62786A),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 7),
                Text(title, style: text.titleMedium?.copyWith(color: _ink)),
                Text(
                  '$minutes min · $setting',
                  style: text.bodySmall?.copyWith(
                    color: const Color(0xFF4D625A),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
