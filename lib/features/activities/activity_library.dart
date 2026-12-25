import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

part 'activity_manager.dart';
part 'activity_firestore.dart';
part 'activity_gallery.dart';
part 'activity_admin_service.dart';
part 'play_zone.dart';

const _cream = Color(0xFFFAF7F2);
const _teal = Color(0xFF5D8A85);
const _terracotta = Color(0xFFBA6D4D);
const _mustard = Color(0xFFD9AE54);
const _ink = Color(0xFF274541);

enum _Library {
  story('Story World', Icons.auto_stories_rounded, _teal),
  play('Play Zone', Icons.sports_soccer_rounded, _terracotta),
  creative('Creative Corner', Icons.palette_outlined, _mustard);

  const _Library(this.label, this.icon, this.colour);

  final String label;
  final IconData icon;
  final Color colour;
}

enum _Setting {
  indoor('Indoors'),
  outdoor('Outdoors'),
  either('Indoors or outdoors');

  const _Setting(this.label);

  final String label;
}

class _Activity {
  const _Activity({
    required this.title,
    required this.library,
    required this.minAge,
    required this.maxAge,
    required this.minutes,
    required this.setting,
    required this.minPlayers,
    required this.maxPlayers,
    required this.materials,
    required this.instructions,
    this.story,
    this.relatedTitle,
  });

  final String title;
  final _Library library;
  final int minAge;
  final int maxAge;
  final int minutes;
  final _Setting setting;
  final int minPlayers;
  final int maxPlayers;
  final List<String> materials;
  final List<String> instructions;
  final String? story;
  final String? relatedTitle;

  String get group => minPlayers == maxPlayers
      ? (minPlayers == 1 ? '1 child' : '$minPlayers children')
      : '$minPlayers–$maxPlayers children';

  String get ageLabel => 'Ages $minAge–$maxAge';
}

const _activities = [
  _Activity(
    title: 'The Lion and the Mouse',
    library: _Library.story,
    minAge: 3,
    maxAge: 8,
    minutes: 8,
    setting: _Setting.either,
    minPlayers: 1,
    maxPlayers: 8,
    materials: [],
    story:
        'A little mouse woke a sleeping lion. The lion caught the mouse, '
        'but let it go when it promised to help him one day. Later, the lion '
        'was trapped in a net. The mouse heard his roar and chewed through '
        'the ropes until he was free. The lion thanked his little friend.',
    instructions: [
      'Read the story aloud and let the children make the animal sounds.',
      'Ask how the mouse helped and what the lion learned.',
    ],
    relatedTitle: 'Story Charades',
  ),
  _Activity(
    title: 'The Little Seed',
    library: _Library.story,
    minAge: 3,
    maxAge: 7,
    minutes: 6,
    setting: _Setting.either,
    minPlayers: 1,
    maxPlayers: 8,
    materials: [],
    story:
        'A seed rested under the soil. Rain softened the ground, and '
        'sunshine warmed it. One morning, a tiny shoot pushed up. It was '
        'small, but it was ready to grow.',
    instructions: [
      'Read the story aloud.',
      'Invite children to crouch like seeds and slowly stretch like shoots.',
    ],
  ),
  _Activity(
    title: 'Freeze Dance',
    library: _Library.play,
    minAge: 4,
    maxAge: 10,
    minutes: 10,
    setting: _Setting.either,
    minPlayers: 2,
    maxPlayers: 20,
    materials: [],
    instructions: [
      'Clear enough room for everyone to move.',
      'Clap a steady rhythm while the children dance.',
      'Stop clapping and have everyone freeze. Change the rhythm and repeat.',
    ],
  ),
  _Activity(
    title: 'Story Charades',
    library: _Library.play,
    minAge: 5,
    maxAge: 12,
    minutes: 15,
    setting: _Setting.indoor,
    minPlayers: 3,
    maxPlayers: 15,
    materials: [],
    instructions: [
      'Pick a character or scene from a story everyone knows.',
      'Take turns acting it out silently while the group guesses.',
      'Try a scene from The Lion and the Mouse.',
    ],
  ),
  _Activity(
    title: 'Leaf Rubbings',
    library: _Library.creative,
    minAge: 4,
    maxAge: 10,
    minutes: 15,
    setting: _Setting.outdoor,
    minPlayers: 1,
    maxPlayers: 10,
    materials: ['Fallen leaves', 'Paper', 'Crayons'],
    instructions: [
      'Put a fallen leaf under a sheet of paper.',
      'Rub the side of a crayon over the paper to reveal its shape.',
      'Compare the shapes and patterns from different leaves.',
    ],
  ),
  _Activity(
    title: 'Paper Chain Craft',
    library: _Library.creative,
    minAge: 6,
    maxAge: 12,
    minutes: 20,
    setting: _Setting.indoor,
    minPlayers: 1,
    maxPlayers: 10,
    materials: ['Paper strips', 'Glue or tape'],
    instructions: [
      'Join one paper strip into a loop.',
      'Thread the next strip through the loop before joining its ends.',
      'Repeat and try making a repeating colour pattern.',
    ],
  ),
  _Activity(
    title: 'Sock Toss',
    library: _Library.play,
    minAge: 3,
    maxAge: 8,
    minutes: 10,
    setting: _Setting.indoor,
    minPlayers: 1,
    maxPlayers: 6,
    materials: ['Rolled-up socks', 'Laundry basket'],
    instructions: [
      'Put the basket a few steps away.',
      'Take turns tossing rolled-up socks into the basket.',
      'Move the basket farther away when it feels too easy.',
    ],
  ),
  _Activity(
    title: 'Nature Colour Hunt',
    library: _Library.play,
    minAge: 4,
    maxAge: 12,
    minutes: 15,
    setting: _Setting.outdoor,
    minPlayers: 1,
    maxPlayers: 12,
    materials: [],
    instructions: [
      'Choose three colours to look for in a safe outdoor area.',
      'Point out something for each colour and describe its shape.',
      'Compare what you found without picking plants.',
    ],
  ),
  _Activity(
    title: 'Shadow Tag',
    library: _Library.play,
    minAge: 6,
    maxAge: 12,
    minutes: 10,
    setting: _Setting.outdoor,
    minPlayers: 2,
    maxPlayers: 10,
    materials: [],
    instructions: [
      'Choose a clear play area and agree on its boundaries.',
      'Try to step on someone’s shadow.',
      'When a shadow is tagged, swap who is trying to tag.',
    ],
  ),
];

enum _PlayFormat {
  individual('Individual'),
  group('Group');

  const _PlayFormat(this.label);
  final String label;

  bool matches(_Activity activity) => switch (this) {
    individual => activity.minPlayers == 1,
    group => activity.maxPlayers >= 2,
  };
}

class ActivityLibraryScreen extends StatefulWidget {
  const ActivityLibraryScreen({
    super.key,
    this.showManagement = false,
    this.firestore,
    this.onStoryWorldTap,
  });

  final bool showManagement;
  final FirebaseFirestore? firestore;
  final VoidCallback? onStoryWorldTap;

  @override
  State<ActivityLibraryScreen> createState() => _ActivityLibraryScreenState();
}

class _ActivityLibraryScreenState extends State<ActivityLibraryScreen> {
  final _catalogue = <_ActivityEntry>[];
  late final _ActivityStore? _store;
  bool _loading = false;
  String? _loadError;

  @override
  void initState() {
    super.initState();
    final firestore = widget.firestore;
    _store = firestore == null ? null : _ActivityStore(firestore);
    if (_store == null) {
      _catalogue.addAll(
        _activities.map(
          (activity) => _ActivityEntry(activity, _Publication.published),
        ),
      );
    } else {
      _loadCatalogue();
    }
  }

  Future<void> _loadCatalogue() async {
    final store = _store!;
    setState(() {
      _loading = true;
      _loadError = null;
    });
    try {
      if (widget.showManagement &&
          store.firestore.app.options.projectId ==
              'demo-wonderspace-activities') {
        await store.seedDemoCatalogue(_activities);
      }
      final loaded = await store.load(manager: widget.showManagement);
      if (!mounted) return;
      setState(() {
        _catalogue
          ..clear()
          ..addAll(loaded);
        _loading = false;
      });
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _loading = false;
        _loadError =
            'Could not load activities. Check your connection and try again.';
      });
      debugPrint('Activity catalogue: $error');
    }
  }

  List<_Activity> get _published => _catalogue
      .where((entry) => entry.status == _Publication.published)
      .map((entry) => entry.activity)
      .toList();

  Future<_Activity?> Function()? _detailLoader(_Activity activity) {
    final store = _store;
    final entry = _catalogue
        .where((item) => identical(item.activity, activity))
        .firstOrNull;
    final id = entry?.id;
    if (store == null || id == null) return null;
    return () => store.loadDetail(id, _catalogue);
  }

  Future<void> _openManager() async {
    await Navigator.of(context).push<void>(
      MaterialPageRoute<void>(
        builder: (_) => _ActivityManager(entries: _catalogue, store: _store),
      ),
    );
    if (mounted) setState(() {});
  }

  final _search = TextEditingController();
  _Library? _library;
  _Setting? _setting;
  _PlayFormat? _format;
  int? _age;
  int? _maxMinutes;
  String _query = '';

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  void _showGameIdeas(_Setting setting) {
    setState(() {
      _library = _Library.play;
      _setting = setting;
    });
  }

  void _clearFilters() {
    _search.clear();
    setState(() {
      _query = '';
      _library = null;
      _setting = null;
      _format = null;
      _age = null;
      _maxMinutes = null;
    });
  }

  bool _matches(_Activity activity) {
    final age = _age;
    final minutes = _maxMinutes;
    final searchable = [
      activity.title,
      activity.library.label,
      ...activity.materials,
    ].join(' ').toLowerCase();

    return (_library == null || activity.library == _library) &&
        (age == null || (age >= activity.minAge && age <= activity.maxAge)) &&
        (minutes == null || activity.minutes <= minutes) &&
        (_setting == null ||
            activity.setting == _Setting.either ||
            activity.setting == _setting) &&
        (_format?.matches(activity) ?? true) &&
        searchable.contains(_query);
  }

  @override
  Widget build(BuildContext context) {
    if (_loading || _loadError != null) {
      return Scaffold(
        backgroundColor: _cream,
        body: Center(
          child: _loading
              ? const CircularProgressIndicator()
              : Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(20),
                      child: Text(_loadError!, textAlign: TextAlign.center),
                    ),
                    OutlinedButton(
                      onPressed: _loadCatalogue,
                      child: const Text('Try again'),
                    ),
                  ],
                ),
        ),
      );
    }
    final published = _published;
    final activities = published.where(_matches).toList();
    final text = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: _cream,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: _ActivityWatermarkedPage(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
                children: [
                  _smallActivityHeader(text),
                  const SizedBox(height: 10),

                  Row(
                    children: [
                      Expanded(
                        child: _gameCard(
                          label: 'Indoor games',
                          icon: Icons.home_outlined,
                          colour: _teal,
                          setting: _Setting.indoor,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _gameCard(
                          label: 'Outdoor games',
                          icon: Icons.park_outlined,
                          colour: _mustard,
                          setting: _Setting.outdoor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _search,
                    decoration: InputDecoration(
                      labelText: 'Search stories, games, or crafts',
                      prefixIcon: const Icon(Icons.search_rounded),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(18),
                      ),
                    ),
                    onChanged: (value) => setState(() {
                      _query = value.trim().toLowerCase();
                    }),
                  ),
                  const SizedBox(height: 12),
                  _ActivityCategoryCards(
                    selected: _library,
                    onChanged: (library) => setState(() => _library = library),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 16,
                    runSpacing: 4,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      _filter<int>(
                        'Any age',
                        _age,
                        List.generate(10, (i) => i + 3),
                        (age) => 'Age $age',
                        (value) => setState(() => _age = value),
                      ),
                      _filter<_Setting>(
                        'Any setting',
                        _setting,
                        [_Setting.indoor, _Setting.outdoor],
                        (setting) => setting.label,
                        (value) => setState(() => _setting = value),
                      ),
                      _filter<_PlayFormat>(
                        'Individual or group',
                        _format,
                        _PlayFormat.values,
                        (format) => format.label,
                        (value) => setState(() => _format = value),
                      ),
                      _filter<int>(
                        'Any time',
                        _maxMinutes,
                        [10, 15, 20],
                        (minutes) => 'Up to $minutes min',
                        (value) => setState(() => _maxMinutes = value),
                      ),
                      TextButton(
                        onPressed: _clearFilters,
                        child: const Text('Clear filters'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  if (activities.isEmpty)
                    const Padding(
                      padding: EdgeInsets.symmetric(vertical: 28),
                      child: Text(
                        'No activities match. Try adjusting your search or filters.',
                        textAlign: TextAlign.center,
                      ),
                    ),
                  _ActivityTwoColumnGrid(
                    activities: activities,
                    onOpen: (activity) => _openActivity(
                      context,
                      activity,
                      published,
                      widget.onStoryWorldTap,
                      loadDetails: _detailLoader(activity),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _smallActivityHeader(TextTheme text) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final sideWidth = constraints.maxWidth >= 350 ? 104.0 : 82.0;

        return ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 54),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(
                width: sideWidth,
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: ClipRect(
                    child: Align(
                      heightFactor: .53,
                      alignment: const Alignment(0, -.16),
                      child: Image.asset(
                        'assets/activity_cards/wonderspace-original-logo.webp',
                        width: sideWidth,
                        semanticLabel: 'WonderSpace',
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Text(
                    'Activity Library',
                    textAlign: TextAlign.center,
                    style: text.titleLarge?.copyWith(
                      color: _ink,
                      fontSize: 23,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              SizedBox(
                width: sideWidth,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    if (widget.showManagement)
                      IconButton(
                        onPressed: _openManager,
                        tooltip: 'Manage activities',
                        icon: const Icon(Icons.edit_note_rounded, color: _teal),
                      ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _gameCard({
    required String label,
    required IconData icon,
    required Color colour,
    required _Setting setting,
  }) {
    final selected = _library == _Library.play && _setting == setting;
    return Semantics(
      selected: selected,
      child: OutlinedButton.icon(
        onPressed: () => _showGameIdeas(setting),
        icon: Icon(icon, size: 16),
        label: Text(label, textAlign: TextAlign.center),
        style: OutlinedButton.styleFrom(
          foregroundColor: _ink,
          backgroundColor: Color.alphaBlend(
            colour.withAlpha(selected ? 75 : 28),
            _cream,
          ),
          side: BorderSide(color: colour),
          shape: const StadiumBorder(),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          minimumSize: const Size(0, 34),
          tapTargetSize: MaterialTapTargetSize.padded,
        ),
      ),
    );
  }

  Widget _filter<T>(
    String label,
    T? selected,
    List<T> values,
    String Function(T) describe,
    ValueChanged<T?> onChanged,
  ) {
    return DropdownButton<T>(
      value: selected,
      hint: Text(label),
      items: [
        DropdownMenuItem<T>(value: null, child: Text(label)),
        for (final value in values)
          DropdownMenuItem<T>(value: value, child: Text(describe(value))),
      ],
      onChanged: onChanged,
    );
  }
}

void _openActivity(
  BuildContext context,
  _Activity activity,
  List<_Activity> published,
  VoidCallback? onStoryWorldTap, {
  Future<_Activity?> Function()? loadDetails,
}) {
  Navigator.of(context).push(
    MaterialPageRoute<void>(
      builder: (_) => loadDetails == null
          ? _ActivityDetails(
              activity: activity,
              published: published,
              onStoryWorldTap: onStoryWorldTap,
            )
          : _LoadedActivityDetails(
              loadDetails: loadDetails,
              published: published,
              onStoryWorldTap: onStoryWorldTap,
            ),
    ),
  );
}

class _LoadedActivityDetails extends StatefulWidget {
  const _LoadedActivityDetails({
    required this.loadDetails,
    required this.published,
    this.onStoryWorldTap,
  });

  final Future<_Activity?> Function() loadDetails;
  final List<_Activity> published;
  final VoidCallback? onStoryWorldTap;

  @override
  State<_LoadedActivityDetails> createState() => _LoadedActivityDetailsState();
}

class _LoadedActivityDetailsState extends State<_LoadedActivityDetails> {
  late Future<_Activity?> _details = widget.loadDetails();

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<_Activity?>(
      future: _details,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasError || snapshot.data == null) {
          return Scaffold(
            appBar: AppBar(title: const Text('Activity Details')),
            body: Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    snapshot.hasError
                        ? 'Could not load this activity.'
                        : 'This activity is no longer available.',
                  ),
                  if (snapshot.hasError)
                    TextButton(
                      onPressed: () =>
                          setState(() => _details = widget.loadDetails()),
                      child: const Text('Try again'),
                    ),
                ],
              ),
            ),
          );
        }
        return _ActivityDetails(
          activity: snapshot.data!,
          published: widget.published,
          onStoryWorldTap: widget.onStoryWorldTap,
        );
      },
    );
  }
}

class _ActivityDetails extends StatelessWidget {
  const _ActivityDetails({
    required this.activity,
    required this.published,
    this.onStoryWorldTap,
  });

  final _Activity activity;
  final List<_Activity> published;
  final VoidCallback? onStoryWorldTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: _cream,
      appBar: AppBar(
        backgroundColor: _cream,
        title: Text(activity.library.label),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
              children: [
                Text(activity.title, style: text.headlineMedium),
                const SizedBox(height: 12),
                _ActivityPicture(
                  library: activity.library,
                  activityTitle: activity.title,
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    Chip(label: Text(activity.ageLabel)),
                    Chip(label: Text('${activity.minutes} min')),
                    Chip(label: Text(activity.group)),
                    Chip(label: Text(activity.setting.label)),
                  ],
                ),
                if (activity.story != null) ...[
                  const SizedBox(height: 20),
                  Text(activity.story!, style: text.bodyLarge),
                ],
                const SizedBox(height: 20),
                Text('Materials', style: text.titleLarge),
                const SizedBox(height: 6),
                Text(
                  activity.materials.isEmpty
                      ? 'No materials needed.'
                      : activity.materials.join(', '),
                ),
                const SizedBox(height: 20),
                Text('How to do it', style: text.titleLarge),
                const SizedBox(height: 6),
                for (var i = 0; i < activity.instructions.length; i++)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text('${i + 1}. ${activity.instructions[i]}'),
                  ),
                if (activity.relatedTitle != null) ...[
                  const SizedBox(height: 20),
                  Text('Keep the story going', style: text.titleLarge),
                  for (final related in published.where(
                    (item) => item.title == activity.relatedTitle,
                  ))
                    OutlinedButton.icon(
                      onPressed: onStoryWorldTap,
                      icon: const Icon(Icons.play_circle_outline_rounded),
                      label: Text(related.title),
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
