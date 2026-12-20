part of 'activity_library.dart';

typedef _PlayGame = ({String id, _Activity activity});

extension _PlayZoneCatalogue on _ActivityStore {
  Stream<List<_PlayGame>> watchPublishedGames() {
    return _documents.where('status', isEqualTo: 'published').snapshots().map((
      snapshot,
    ) {
      final games = [
        for (final doc in snapshot.docs)
          if (doc.data()['library'] == _Library.play.name &&
              _hasActivityFields(doc.data()))
            (id: doc.id, activity: _decode(doc.data(), const {})),
      ];
      games.sort((a, b) => a.activity.title.compareTo(b.activity.title));
      return games;
    });
  }
}

class _PlayZoneScreen extends StatefulWidget {
  const _PlayZoneScreen({required this.load, this.initialSetting});
  final Stream<List<_PlayGame>> Function() load;
  final _Setting? initialSetting;

  @override
  State<_PlayZoneScreen> createState() => _PlayZoneScreenState();
}

class _PlayZoneScreenState extends State<_PlayZoneScreen> {
  late Stream<List<_PlayGame>> _games = widget.load();
  late _Setting? _setting = widget.initialSetting;
  final _earned = <String>{};
  final _search = TextEditingController();
  _PlayFormat? _format;
  int? _age;

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  bool _matches(_PlayGame game) {
    final activity = game.activity;
    final query = _search.text.trim().toLowerCase();
    final words = [
      activity.title,
      ...activity.materials,
    ].join(' ').toLowerCase();
    return words.contains(query) &&
        (_setting == null ||
            activity.setting == _setting ||
            activity.setting == _Setting.either) &&
        (_format?.matches(activity) ?? true) &&
        (_age == null ||
            (_age! >= activity.minAge && _age! <= activity.maxAge));
  }

  Future<void> _openGame(_PlayGame game) async {
    final finished = await Navigator.of(context).push<bool>(
      MaterialPageRoute<bool>(
        builder: (_) => _PlayGameScreen(game: game.activity),
      ),
    );
    if (mounted && finished == true) setState(() => _earned.add(game.id));
  }

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      backgroundColor: _cream,
      appBar: AppBar(
        backgroundColor: _cream,
        foregroundColor: _ink,
        title: const Text('Play Zone'),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: _ActivityWatermarkedPage(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
                children: [
                  _PlayStarTrail(earned: _earned.length),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _search,
                    onChanged: (_) => setState(() {}),
                    decoration: const InputDecoration(
                      labelText: 'Find a game',
                      prefixIcon: Icon(Icons.search_rounded),
                      border: OutlineInputBorder(),
                    ),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 6,
                    children: [
                      for (final option in <(_Setting?, String)>[
                        (null, 'All games'),
                        (_Setting.indoor, '🏠 Indoors'),
                        (_Setting.outdoor, '☀️ Outdoors'),
                      ])
                        ChoiceChip(
                          label: Text(option.$2),
                          selected: _setting == option.$1,
                          onSelected: (_) =>
                              setState(() => _setting = option.$1),
                        ),
                    ],
                  ),
                  Wrap(
                    spacing: 12,
                    runSpacing: 4,
                    children: [
                      DropdownButton<int>(
                        value: _age,
                        hint: const Text('Any age'),
                        onChanged: (value) => setState(() => _age = value),
                        items: [
                          const DropdownMenuItem<int>(child: Text('Any age')),
                          for (var age = 3; age <= 12; age++)
                            DropdownMenuItem(
                              value: age,
                              child: Text('Age $age'),
                            ),
                        ],
                      ),
                      DropdownButton<_PlayFormat>(
                        value: _format,
                        hint: const Text('Any group size'),
                        onChanged: (value) => setState(() => _format = value),
                        items: [
                          const DropdownMenuItem<_PlayFormat>(
                            child: Text('Any group size'),
                          ),
                          for (final format in _PlayFormat.values)
                            DropdownMenuItem(
                              value: format,
                              child: Text(format.label),
                            ),
                        ],
                      ),
                      TextButton(
                        onPressed: () {
                          _search.clear();
                          setState(() {
                            _setting = null;
                            _age = null;
                            _format = null;
                          });
                        },
                        child: const Text('Clear filters'),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  StreamBuilder<List<_PlayGame>>(
                    stream: _games,
                    builder: (context, snapshot) {
                      if (snapshot.hasError) {
                        return Column(
                          children: [
                            const Text('Could not load the games.'),
                            TextButton(
                              onPressed: () =>
                                  setState(() => _games = widget.load()),
                              child: const Text('Try again'),
                            ),
                          ],
                        );
                      }
                      if (!snapshot.hasData) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      final games = snapshot.data!;
                      final matches = games.where(_matches).toList();
                      if (matches.isEmpty) {
                        return Text(
                          games.isEmpty
                              ? 'No games have been published yet.'
                              : 'No games match these filters.',
                        );
                      }
                      return LayoutBuilder(
                        builder: (context, constraints) {
                          final columns = constraints.maxWidth >= 320 ? 2 : 1;
                          final width =
                              (constraints.maxWidth - (columns - 1) * 12) /
                              columns;
                          return Wrap(
                            spacing: 12,
                            runSpacing: 12,
                            children: [
                              for (final game in matches)
                                SizedBox(
                                  key: ValueKey(game.id),
                                  width: width,
                                  child: TweenAnimationBuilder<double>(
                                    tween: Tween(begin: 0.94, end: 1),
                                    duration: const Duration(milliseconds: 240),
                                    builder: (_, scale, child) =>
                                        Transform.scale(
                                          scale: scale,
                                          child: child,
                                        ),
                                    child: Card(
                                      color: Colors.white,
                                      clipBehavior: Clip.antiAlias,
                                      child: InkWell(
                                        onTap: () => _openGame(game),
                                        child: Padding(
                                          padding: const EdgeInsets.all(10),
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              _PlayPictureBadge(
                                                game: game.activity,
                                              ),
                                              const SizedBox(height: 8),
                                              Text(
                                                game.activity.title,
                                                style: text.titleMedium
                                                    ?.copyWith(color: _ink),
                                              ),
                                              Text(
                                                '${game.activity.ageLabel} · ${game.activity.minutes} min',
                                              ),
                                              Text(
                                                '${game.activity.setting.label} · ${game.activity.group}',
                                              ),
                                              if (_earned.contains(game.id))
                                                const Text('⭐ Played'),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _PlayGameScreen extends StatefulWidget {
  const _PlayGameScreen({required this.game});
  final _Activity game;

  @override
  State<_PlayGameScreen> createState() => _PlayGameScreenState();
}

class _PlayGameScreenState extends State<_PlayGameScreen> {
  int _step = -1;

  @override
  Widget build(BuildContext context) {
    final game = widget.game;
    final steps = game.instructions;
    final finished = _step == steps.length;
    final label = finished
        ? 'Back to Play Zone'
        : _step < 0
        ? 'Start game'
        : _step == steps.length - 1
        ? 'Finish game'
        : 'Next step';

    return Scaffold(
      backgroundColor: _cream,
      appBar: AppBar(
        backgroundColor: _cream,
        foregroundColor: _ink,
        title: Text(game.title),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: _ActivityWatermarkedPage(
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  _ActivityPicture(
                    library: _Library.play,
                    activityTitle: game.title,
                    aspectRatio: 2,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '${game.ageLabel} · ${game.minutes} min · ${game.group}',
                  ),
                  const SizedBox(height: 12),
                  TweenAnimationBuilder<double>(
                    tween: Tween(
                      begin: 0,
                      end: _step < 0 ? 0 : _step / steps.length,
                    ),
                    duration: const Duration(milliseconds: 250),
                    builder: (_, value, _) => LinearProgressIndicator(
                      value: value,
                      color: _teal,
                      backgroundColor: const Color(0xFFE8EDE8),
                    ),
                  ),
                  const SizedBox(height: 16),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    child: Column(
                      key: ValueKey(_step),
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Text(
                          finished
                              ? '⭐ You earned a star!'
                              : _step < 0
                              ? 'Get ready'
                              : 'Step ${_step + 1} of ${steps.length}',
                          style: Theme.of(context).textTheme.headlineSmall
                              ?.copyWith(color: _ink),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          finished
                              ? 'Great playing! Pick another game whenever you are ready.'
                              : _step < 0
                              ? (game.materials.isEmpty
                                    ? 'No materials needed.'
                                    : 'You will need: ${game.materials.join(', ')}.')
                              : steps[_step],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 20),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: _teal,
                      foregroundColor: Colors.white,
                    ),
                    onPressed: steps.isEmpty
                        ? null
                        : () {
                            if (finished) {
                              Navigator.of(context).pop(true);
                            } else {
                              setState(() => _step++);
                            }
                          },
                    child: Text(label),
                  ),
                  if (_step > 0 && !finished)
                    TextButton(
                      onPressed: () => setState(() => _step--),
                      child: const Text('Previous step'),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

const _playZoneSamples = <_PlayGame>[
  (
    id: "s5-freeze-dance",
    activity: _Activity(
      title: "Freeze Dance",
      library: _Library.play,
      setting: _Setting.indoor,
      minAge: 4,
      maxAge: 10,
      minutes: 10,
      minPlayers: 2,
      maxPlayers: 10,
      materials: ["Music player"],
      instructions: [
        "Clear a space and choose someone to control the music.",
        "Dance while the music plays. Freeze when it stops.",
        "Choose a new leader and play another round.",
      ],
    ),
  ),
  (
    id: "s5-sock-toss",
    activity: _Activity(
      title: "Sock Toss",
      library: _Library.play,
      setting: _Setting.indoor,
      minAge: 4,
      maxAge: 12,
      minutes: 10,
      minPlayers: 1,
      maxPlayers: 6,
      materials: ["Rolled socks", "Laundry basket"],
      instructions: [
        "Set the basket on the floor and mark a throwing line.",
        "Take turns tossing three rolled socks into the basket.",
        "Try a closer or farther line and see which distance feels right.",
      ],
    ),
  ),
  (
    id: "s5-story-charades",
    activity: _Activity(
      title: "Story Charades",
      library: _Library.play,
      setting: _Setting.either,
      minAge: 6,
      maxAge: 12,
      minutes: 15,
      minPlayers: 2,
      maxPlayers: 10,
      materials: ["Paper", "Pencil"],
      instructions: [
        "Write familiar characters or actions on little slips.",
        "Pick a slip and act it out silently while others guess.",
        "Swap actors. Make up a new clue together at the end.",
      ],
    ),
  ),
  (
    id: "s5-nature-colour-hunt",
    activity: _Activity(
      title: "Nature Colour Hunt",
      library: _Library.play,
      setting: _Setting.outdoor,
      minAge: 4,
      maxAge: 12,
      minutes: 15,
      minPlayers: 1,
      maxPlayers: 8,
      materials: [],
      instructions: [
        "Choose a safe area and pick three colours to look for.",
        "Point to something for each colour without picking it up.",
        "Compare your finds and choose a colour for another round.",
      ],
    ),
  ),
  (
    id: "s5-shadow-tag",
    activity: _Activity(
      title: "Shadow Tag",
      library: _Library.play,
      setting: _Setting.outdoor,
      minAge: 6,
      maxAge: 12,
      minutes: 10,
      minPlayers: 2,
      maxPlayers: 8,
      materials: [],
      instructions: [
        "Agree on boundaries in a flat, sunny space away from traffic.",
        "Try to step on another player's shadow while leaving space between players.",
        "Switch who is tagging after each successful tag.",
      ],
    ),
  ),
  (
    id: "s5-pattern-parade",
    activity: _Activity(
      title: "Pattern Parade",
      library: _Library.play,
      setting: _Setting.either,
      minAge: 5,
      maxAge: 12,
      minutes: 15,
      minPlayers: 1,
      maxPlayers: 8,
      materials: ["Paper", "Coloured pencils"],
      instructions: [
        "Draw a repeating pattern using three shapes or colours.",
        "Cover the end and invite someone to guess what comes next, or solve it yourself later.",
        "Invent a new pattern with a surprise rule and explain it.",
      ],
    ),
  ),
];

class _PlayPictureBadge extends StatelessWidget {
  const _PlayPictureBadge({required this.game});
  final _Activity game;

  @override
  Widget build(BuildContext context) {
    const badges = {
      'Freeze Dance': '🎵',
      'Sock Toss': '🧦',
      'Story Charades': '🎭',
      'Nature Colour Hunt': '🍃',
      'Shadow Tag': '☀️',
      'Pattern Parade': '🌈',
    };

    return Stack(
      children: [
        _ActivityPicture(
          library: _Library.play,
          activityTitle: game.title,
          aspectRatio: 1.5,
        ),
        PositionedDirectional(
          top: 6,
          end: 6,
          child: ExcludeSemantics(
            child: Container(
              width: 31,
              height: 31,
              alignment: Alignment.center,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFFFF1D9),
              ),
              child: Text(
                badges[game.title] ??
                    (game.setting == _Setting.outdoor ? '🍃' : '🎲'),
                style: const TextStyle(fontSize: 15),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _PlayStarTrail extends StatelessWidget {
  const _PlayStarTrail({required this.earned});

  final int earned;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 260);

    final message = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Ready, set, play!',
          style: text.headlineSmall?.copyWith(
            color: _ink,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          earned >= 3
              ? 'You filled your star trail!'
              : 'Play three different games to fill your star trail.',
          style: text.bodyMedium?.copyWith(color: const Color(0xFF4D625A)),
        ),
      ],
    );

    final trail = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var slot = 0; slot < 3; slot++) ...[
              if (slot > 0)
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 4),
                  child: Icon(
                    Icons.more_horiz,
                    size: 14,
                    color: Color(0xFFAA9575),
                  ),
                ),
              AnimatedContainer(
                duration: duration,
                curve: Curves.easeOut,
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: slot < earned
                      ? const Color(0xFFF7D993)
                      : const Color(0xFFFFFCF4),
                  border: Border.all(color: const Color(0xFFE2D1AF)),
                ),
                child: Center(
                  child: Container(
                    width: 34,
                    height: 34,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFFE8D8B9)),
                    ),
                    child: AnimatedSwitcher(
                      duration: duration,
                      child: Icon(
                        slot < earned
                            ? Icons.star_rounded
                            : Icons.star_border_rounded,
                        key: ValueKey(slot < earned),
                        color: slot < earned ? const Color(0xFF85551C) : _teal,
                        size: 21,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
        const SizedBox(height: 7),
        Text(
          '⭐ Stars this visit: $earned',
          style: text.labelMedium?.copyWith(color: const Color(0xFF4D625A)),
        ),
      ],
    );

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFFFBF4E6),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: const Color(0xFFE9DCC4)),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) => constraints.maxWidth >= 460
            ? Row(
                children: [
                  Expanded(child: message),
                  const SizedBox(width: 20),
                  trail,
                ],
              )
            : Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [message, const SizedBox(height: 12), trail],
              ),
      ),
    );
  }
}
