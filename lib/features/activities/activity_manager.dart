part of 'activity_library.dart';

enum _Publication {
  draft('Draft'),
  published('Published'),
  archived('Archived');

  const _Publication(this.label);
  final String label;
}

enum _ActivityAction { preview, edit, publish, unpublish, archive, restore }

class _ActivityEntry {
  _ActivityEntry(this.activity, this.status, {this.id, this.revision = 0});

  _Activity activity;
  _Publication status;
  String? id;
  int revision;
}

class _ActivityWatermarkedPage extends StatelessWidget {
  const _ActivityWatermarkedPage({required this.child});

  final Widget child;

  static const _gold = Color(0x77D9AE54);
  static const _sage = Color(0x705D8A85);
  static const _lilac = Color(0x708878A0);
  static const _clay = Color(0x65BA6D4D);

  static const _marks = [
    (Alignment(-.97, -.93), Icons.wb_sunny_outlined, _gold, 20.0),
    (Alignment(.96, -.87), Icons.nightlight_round, _lilac, 17.0),
    (Alignment(-.98, -.68), Icons.eco_outlined, _sage, 16.0),
    (Alignment(.98, -.56), Icons.star_outline_rounded, _gold, 15.0),
    (Alignment(-.98, -.38), Icons.auto_stories_outlined, _clay, 16.0),
    (Alignment(.97, -.22), Icons.eco_outlined, _sage, 17.0),
    (Alignment(-.98, -.06), Icons.nightlight_round, _lilac, 15.0),
    (Alignment(.98, .08), Icons.wb_sunny_outlined, _gold, 17.0),
    (Alignment(-.98, .25), Icons.star_outline_rounded, _gold, 14.0),
    (Alignment(.98, .41), Icons.auto_stories_outlined, _clay, 16.0),
    (Alignment(-.97, .60), Icons.eco_outlined, _sage, 17.0),
    (Alignment(.97, .72), Icons.nightlight_round, _lilac, 16.0),
    (Alignment(-.96, .88), Icons.auto_stories_outlined, _clay, 15.0),
    (Alignment(.96, .94), Icons.star_outline_rounded, _gold, 16.0),
  ];

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.passthrough,
      children: [
        Positioned.fill(
          child: IgnorePointer(
            child: ExcludeSemantics(
              child: Stack(
                children: [
                  for (final (alignment, icon, colour, size) in _marks)
                    Align(
                      alignment: alignment,
                      child: Icon(icon, color: colour, size: size),
                    ),
                ],
              ),
            ),
          ),
        ),
        child,
      ],
    );
  }
}

class _ActivityManager extends StatefulWidget {
  const _ActivityManager({required this.entries, this.store});

  final List<_ActivityEntry> entries;
  final _ActivityStore? store;

  @override
  State<_ActivityManager> createState() => _ActivityManagerState();
}

class _ActivityManagerState extends State<_ActivityManager> {
  _Publication? _filter;
  bool _saving = false;

  Future<void> _edit([_ActivityEntry? entry]) async {
    final oldTitle = entry?.activity.title;
    final item = await Navigator.of(context).push<_ActivityEntry>(
      MaterialPageRoute<_ActivityEntry>(
        builder: (_) => _ActivityEditor(
          entries: widget.entries,
          entry: entry,
          onSave: (activity) async {
            final item = entry ?? _ActivityEntry(activity, _Publication.draft);
            if (!await _persist(item, activity, item.status)) return null;
            item.activity = activity;
            return item;
          },
        ),
      ),
    );
    if (!mounted || item == null) return;

    setState(() {
      if (entry == null) {
        widget.entries.insert(0, item);
        _filter = _Publication.draft;
      } else if (oldTitle != item.activity.title) {
        for (final linked in widget.entries.where(
          (other) => other.activity.relatedTitle == oldTitle,
        )) {
          linked.activity = _renameRelatedGame(
            linked.activity,
            item.activity.title,
          );
        }
      }
    });
    _showNotice(entry == null ? 'Draft saved.' : 'Changes saved.');
  }

  Future<bool> _persist(
    _ActivityEntry entry,
    _Activity activity,
    _Publication status,
  ) async {
    final store = widget.store;
    if (store == null) return true;
    if (_saving) return false;

    setState(() => _saving = true);
    try {
      await store.save(entry, activity, status, widget.entries);
      return true;
    } on StateError catch (error) {
      if (mounted) _showNotice(error.message);
      return false;
    } on FirebaseException catch (error) {
      if (mounted) {
        _showNotice(
          error.code == 'permission-denied'
              ? 'Could not save. Check permissions and the activity field limits.'
              : 'Could not save to Firestore. Check your connection and try again.',
        );
      }
      return false;
    } finally {
      if (mounted) setState(() => _saving = false);
    }
  }

  void _showNotice(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(message)));
  }

  void _apply(_ActivityEntry entry, _ActivityAction action) {
    switch (action) {
      case _ActivityAction.preview:
        final published = widget.entries
            .where((item) => item.status == _Publication.published)
            .map((item) => item.activity)
            .toList();
        _openActivity(context, entry.activity, published, null);
      case _ActivityAction.edit:
        _edit(entry);
      case _ActivityAction.publish:
        _changeStatus(
          entry,
          _Publication.published,
          'Published to the Activity Library.',
        );
      case _ActivityAction.unpublish:
      case _ActivityAction.restore:
        _changeStatus(entry, _Publication.draft, 'Moved to drafts.');
      case _ActivityAction.archive:
        _changeStatus(entry, _Publication.archived, 'Activity archived.');
    }
  }

  Future<void> _changeStatus(
    _ActivityEntry entry,
    _Publication status,
    String message,
  ) async {
    if (!await _persist(entry, entry.activity, status) || !mounted) return;
    setState(() {
      entry.status = status;
      if (_filter != null) _filter = status;
    });
    _showNotice(message);
  }

  @override
  Widget build(BuildContext context) {
    final entries = widget.entries.where(
      (entry) => _filter == null || entry.status == _filter,
    );

    return Scaffold(
      backgroundColor: _cream,
      appBar: AppBar(
        backgroundColor: _cream,
        title: const Text('Manage activities'),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: _ActivityWatermarkedPage(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                children: [
                  FilledButton.icon(
                    onPressed: _saving ? null : () => _edit(),
                    icon: const Icon(Icons.add_rounded),
                    label: const Text('New activity'),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 4,
                    children: [
                      ChoiceChip(
                        label: const Text('All'),
                        selected: _filter == null,
                        onSelected: (_) => setState(() => _filter = null),
                      ),
                      for (final status in _Publication.values)
                        ChoiceChip(
                          label: Text(status.label),
                          selected: _filter == status,
                          onSelected: (selected) => setState(() {
                            _filter = selected ? status : null;
                          }),
                        ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  if (entries.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(20),
                      child: Text('No activities with this status.'),
                    ),
                  for (final entry in entries)
                    Card(
                      color: Colors.white,
                      child: ListTile(
                        leading: Icon(
                          entry.activity.library.icon,
                          color: _teal,
                        ),
                        title: Text(entry.activity.title),
                        subtitle: Text(
                          '${entry.activity.library.label} · ${entry.status.label}',
                        ),
                        trailing: PopupMenuButton<_ActivityAction>(
                          tooltip: 'Activity actions',
                          enabled: !_saving,
                          onSelected: (action) => _apply(entry, action),
                          itemBuilder: (context) => [
                            const PopupMenuItem(
                              value: _ActivityAction.preview,
                              child: Text('Preview'),
                            ),
                            const PopupMenuItem(
                              value: _ActivityAction.edit,
                              child: Text('Edit'),
                            ),
                            if (entry.status == _Publication.draft)
                              const PopupMenuItem(
                                value: _ActivityAction.publish,
                                child: Text('Publish'),
                              ),
                            if (entry.status == _Publication.published)
                              const PopupMenuItem(
                                value: _ActivityAction.unpublish,
                                child: Text('Move to draft'),
                              ),
                            if (entry.status == _Publication.archived)
                              const PopupMenuItem(
                                value: _ActivityAction.restore,
                                child: Text('Restore to draft'),
                              )
                            else
                              const PopupMenuItem(
                                value: _ActivityAction.archive,
                                child: Text('Archive'),
                              ),
                          ],
                        ),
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
}

_Activity _renameRelatedGame(_Activity activity, String newTitle) {
  return _Activity(
    title: activity.title,
    library: activity.library,
    minAge: activity.minAge,
    maxAge: activity.maxAge,
    minutes: activity.minutes,
    setting: activity.setting,
    minPlayers: activity.minPlayers,
    maxPlayers: activity.maxPlayers,
    materials: activity.materials,
    instructions: activity.instructions,
    story: activity.story,
    relatedTitle: newTitle,
  );
}

class _ActivityEditor extends StatefulWidget {
  const _ActivityEditor({
    required this.entries,
    required this.entry,
    required this.onSave,
  });

  final List<_ActivityEntry> entries;
  final _ActivityEntry? entry;
  final Future<_ActivityEntry?> Function(_Activity) onSave;

  @override
  State<_ActivityEditor> createState() => _ActivityEditorState();
}

class _ActivityEditorState extends State<_ActivityEditor> {
  final _form = GlobalKey<FormState>();
  late final TextEditingController _title;
  late final TextEditingController _minutes;
  late final TextEditingController _minPlayers;
  late final TextEditingController _maxPlayers;
  late final TextEditingController _materials;
  late final TextEditingController _instructions;
  late final TextEditingController _story;
  late _Library _library;
  late _Setting _setting;
  late int _minAge;
  late int _maxAge;
  String? _relatedTitle;

  @override
  void initState() {
    super.initState();
    final activity = widget.entry?.activity;
    _title = TextEditingController(text: activity?.title);
    _minutes = TextEditingController(
      text: (activity?.minutes ?? 15).toString(),
    );
    _minPlayers = TextEditingController(
      text: (activity?.minPlayers ?? 1).toString(),
    );
    _maxPlayers = TextEditingController(
      text: (activity?.maxPlayers ?? 4).toString(),
    );
    _materials = TextEditingController(text: activity?.materials.join('\n'));
    _instructions = TextEditingController(
      text: activity?.instructions.join('\n'),
    );
    _story = TextEditingController(text: activity?.story);
    _library = activity?.library ?? _Library.play;
    _setting = activity?.setting ?? _Setting.either;
    _minAge = activity?.minAge ?? 4;
    _maxAge = activity?.maxAge ?? 8;
    _relatedTitle = activity?.relatedTitle;
  }

  @override
  void dispose() {
    for (final controller in [
      _title,
      _minutes,
      _minPlayers,
      _maxPlayers,
      _materials,
      _instructions,
      _story,
    ]) {
      controller.dispose();
    }
    super.dispose();
  }

  bool _submitting = false;

  Future<void> _save() async {
    if (_submitting || !_form.currentState!.validate()) return;
    final activity = _Activity(
      title: _title.text.trim(),
      library: _library,
      minAge: _minAge,
      maxAge: _maxAge,
      minutes: int.parse(_minutes.text.trim()),
      setting: _setting,
      minPlayers: int.parse(_minPlayers.text.trim()),
      maxPlayers: int.parse(_maxPlayers.text.trim()),
      materials: _lines(_materials.text),
      instructions: _lines(_instructions.text),
      story: _library == _Library.story ? _story.text.trim() : null,
      relatedTitle: _library == _Library.story ? _relatedTitle : null,
    );

    setState(() => _submitting = true);
    try {
      final saved = await widget.onSave(activity);
      if (mounted && saved != null) Navigator.of(context).pop(saved);
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  List<String> _lines(String text) => text
      .split('\n')
      .map((line) => line.trim())
      .where((line) => line.isNotEmpty)
      .toList();

  String? _required(String? value) =>
      (value ?? '').trim().isEmpty ? 'Enter a value.' : null;

  String? _positive(String? value) {
    final number = int.tryParse((value ?? '').trim());
    return number == null || number < 1 ? 'Enter a positive number.' : null;
  }

  String? _validateTitle(String? value) {
    final title = (value ?? '').trim().toLowerCase();
    if (title.isEmpty) return 'Enter a title.';
    final nameInUse = widget.entries.any(
      (other) =>
          !identical(other, widget.entry) &&
          other.activity.title.toLowerCase() == title,
    );
    return nameInUse ? 'An activity already uses this title.' : null;
  }

  Widget _field(
    String label,
    TextEditingController controller, {
    int lines = 1,
    bool numeric = false,
    FormFieldValidator<String>? validator,
  }) {
    return TextFormField(
      controller: controller,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(14)),
        ),
        filled: true,
        fillColor: Colors.white,
      ),
      maxLines: lines,
      keyboardType: numeric
          ? TextInputType.number
          : (lines > 1 ? TextInputType.multiline : TextInputType.text),
      validator: validator,
    );
  }

  Widget _select<T extends Object>(
    String label,
    T value,
    List<T> values,
    String Function(T) describe,
    ValueChanged<T> changed, {
    FormFieldValidator<T>? validator,
  }) {
    return DropdownButtonFormField<T>(
      isExpanded: true,
      initialValue: value,
      decoration: InputDecoration(
        labelText: label,
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(Radius.circular(14)),
        ),
        filled: true,
        fillColor: Colors.white,
      ),
      items: [
        for (final option in values)
          DropdownMenuItem(value: option, child: Text(describe(option))),
      ],
      onChanged: (option) {
        if (option != null) changed(option);
      },
      validator: validator,
    );
  }

  @override
  Widget build(BuildContext context) {
    final ages = List.generate(10, (index) => index + 3);
    final games = [
      for (final item in widget.entries)
        if (item.activity.library == _Library.play &&
            !identical(item, widget.entry) &&
            (item.status == _Publication.published ||
                item.activity.title == _relatedTitle))
          item.activity.title,
    ];
    return Scaffold(
      backgroundColor: _cream,
      appBar: AppBar(
        backgroundColor: _cream,
        title: Text(widget.entry == null ? 'New activity' : 'Edit activity'),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Form(
              key: _form,
              child: ListView(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                children: [
                  _field('Title', _title, validator: _validateTitle),
                  const SizedBox(height: 12),
                  _select(
                    'Library',
                    _library,
                    _Library.values,
                    (item) => item.label,
                    (item) {
                      setState(() => _library = item);
                    },
                    validator: (value) {
                      final original = widget.entry?.activity;
                      if (original?.library == _Library.play &&
                          value != _Library.play &&
                          widget.entries.any(
                            (item) =>
                                item.activity.relatedTitle == original!.title,
                          )) {
                        return 'A story links to this game. Remove that link first.';
                      }
                      return null;
                    },
                  ),
                  const SizedBox(height: 12),
                  _select(
                    'Setting',
                    _setting,
                    _Setting.values,
                    (item) => item.label,
                    (item) {
                      setState(() => _setting = item);
                    },
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _select(
                          'Minimum age',
                          _minAge,
                          ages,
                          (age) => '$age',
                          (age) {
                            setState(() => _minAge = age);
                          },
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _select(
                          'Maximum age',
                          _maxAge,
                          ages,
                          (age) => '$age',
                          (age) {
                            setState(() => _maxAge = age);
                          },
                          validator: (age) => age != null && age < _minAge
                              ? 'Check the age range.'
                              : null,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _field(
                    'Duration in minutes',
                    _minutes,
                    numeric: true,
                    validator: _positive,
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _field(
                          'Min. players',
                          _minPlayers,
                          numeric: true,
                          validator: _positive,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _field(
                          'Max. players',
                          _maxPlayers,
                          numeric: true,
                          validator: (value) {
                            final validation = _positive(value);
                            if (validation != null) return validation;
                            final minimum = int.tryParse(
                              _minPlayers.text.trim(),
                            );
                            final maximum = int.parse(value!.trim());
                            return minimum != null && maximum < minimum
                                ? 'Check the player range.'
                                : null;
                          },
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  _field('Materials (one per line)', _materials, lines: 2),
                  const SizedBox(height: 12),
                  _field(
                    'Instructions (one step per line)',
                    _instructions,
                    lines: 3,
                    validator: _required,
                  ),
                  if (_library == _Library.story) ...[
                    const SizedBox(height: 12),
                    _field(
                      'Story text',
                      _story,
                      lines: 4,
                      validator: _required,
                    ),
                    const SizedBox(height: 12),
                    _select(
                      'Related game',
                      games.contains(_relatedTitle) ? _relatedTitle! : '',
                      ['', ...games],
                      (title) => title.isEmpty ? 'None' : title,
                      (title) => setState(
                        () => _relatedTitle = title.isEmpty ? null : title,
                      ),
                    ),
                  ],
                  const SizedBox(height: 20),
                  FilledButton.icon(
                    onPressed: _submitting ? null : _save,
                    icon: const Icon(Icons.check_rounded),
                    label: Text(
                      widget.entry == null ? 'Save draft' : 'Save changes',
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
}
