import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../../models/activity_model.dart';
import '../../models/session_model.dart';
import '../../services/child_service.dart';
import '../../viewmodels/activity_view_model.dart';
import '../../viewmodels/session_view_model.dart';
import '../../widgets/activity_artwork.dart';

class SessionPlannerScreen extends StatefulWidget {
  const SessionPlannerScreen({super.key});

  @override
  State<SessionPlannerScreen> createState() => _SessionPlannerScreenState();
}

class _SessionPlannerScreenState extends State<SessionPlannerScreen> {
  static const Color cream = Color(0xFFFAF7F1);
  static const Color teal = Color(0xFF5D8A85);
  static const Color terracotta = Color(0xFFBA6D4D);
  static const Color sage = Color(0xFF8EA88E);
  static const Color dark = Color(0xFF354B46);

  final ChildService _childService = ChildService();
  late final ActivityViewModel _activityViewModel;
  late final SessionViewModel _sessionViewModel;

  @override
  void initState() {
    super.initState();
    _activityViewModel = ActivityViewModel();
    _sessionViewModel = SessionViewModel();

    _activityViewModel.addListener(_refresh);
    _sessionViewModel.addListener(_refresh);

    _activityViewModel.loadActivities();
    _sessionViewModel.loadSessions();
  }

  void _refresh() {
    if (mounted) setState(() {});
  }

  @override
  void dispose() {
    _activityViewModel.removeListener(_refresh);
    _sessionViewModel.removeListener(_refresh);
    _activityViewModel.dispose();
    _sessionViewModel.dispose();
    super.dispose();
  }

  Future<void> _openSessionForm({
    required List<QueryDocumentSnapshot<Map<String, dynamic>>> children,
    SessionModel? existingSession,
  }) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: cream,
      builder: (context) => _SessionForm(
        children: children,
        activities: _activityViewModel.activities,
        viewModel: _sessionViewModel,
        existingSession: existingSession,
      ),
    );
  }

  Future<void> _deleteSession(SessionModel session) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: cream,
        title: Text(
          'Delete this session?',
          style: GoogleFonts.fredoka(
            color: dark,
            fontWeight: FontWeight.w600,
          ),
        ),
        content: const Text('This planned activity will be removed.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('Keep it'),
          ),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: terracotta),
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirmed != true || !mounted) return;

    final success = await _sessionViewModel.deleteSession(session.id);
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          success ? 'Session deleted.' : 'Could not delete this session.',
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      appBar: AppBar(
        backgroundColor: cream,
        foregroundColor: dark,
        elevation: 0,
        title: Text(
          'Session Planner',
          style: GoogleFonts.fredoka(
            color: dark,
            fontSize: 23,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: _childService.getChildren(),
        builder: (context, snapshot) {
          final children = snapshot.data?.docs ?? [];

          return ListView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
            children: [
              _buildWelcomeCard(),
              const SizedBox(height: 24),
              _buildSectionHeading('Your children', 'Who is joining?'),
              const SizedBox(height: 12),
              if (snapshot.connectionState == ConnectionState.waiting &&
                  !snapshot.hasData)
                const Center(child: CircularProgressIndicator(color: teal))
              else if (snapshot.hasError)
                _buildMessageCard('Unable to load child profiles.')
              else if (children.isEmpty)
                _buildMessageCard(
                  'Add a child profile before planning a session.',
                )
              else
                _buildChildrenSummary(children),
              const SizedBox(height: 26),
              _buildSectionHeading('Your activities', 'Ideas for their day'),
              const SizedBox(height: 12),
              _buildActivitySummary(children),
              const SizedBox(height: 28),
              Row(
                children: [
                  Expanded(
                    child: _buildSectionHeading(
                      'Upcoming sessions',
                      'A little plan goes a long way',
                    ),
                  ),
                  Text(
                    '${_sessionViewModel.sessions.length}',
                    style: GoogleFonts.fredoka(
                      color: teal,
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              _buildSessionsList(children),
              const SizedBox(height: 22),
              SizedBox(
                height: 54,
                child: FilledButton.icon(
                  onPressed: children.isEmpty ||
                          _activityViewModel.isLoading ||
                          _activityViewModel.activities.isEmpty
                      ? null
                      : () => _openSessionForm(children: children),
                  style: FilledButton.styleFrom(
                    backgroundColor: teal,
                    foregroundColor: Colors.white,
                    disabledBackgroundColor: teal.withValues(alpha: 0.3),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                  ),
                  icon: const Icon(Icons.add_rounded),
                  label: Text(
                    'Plan a new session',
                    style: GoogleFonts.nunito(
                      fontWeight: FontWeight.w800,
                      fontSize: 15,
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  Widget _buildWelcomeCard() {
    return Container(
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFFE6EEE5),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Make time for little moments.',
                  style: GoogleFonts.fredoka(
                    color: dark,
                    fontSize: 23,
                    height: 1.2,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Plan meaningful activities and create memories together.',
                  style: GoogleFonts.nunito(
                    color: dark.withValues(alpha: 0.8),
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 10),
          const Icon(
            Icons.event_available_rounded,
            size: 54,
            color: teal,
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeading(String title, String subtitle) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.fredoka(
            color: dark,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          subtitle,
          style: GoogleFonts.nunito(
            color: dark.withValues(alpha: 0.65),
            fontSize: 12,
          ),
        ),
      ],
    );
  }

  Widget _buildChildrenSummary(
    List<QueryDocumentSnapshot<Map<String, dynamic>>> children,
  ) {
    return Wrap(
      spacing: 9,
      runSpacing: 9,
      children: children.map((child) {
        final data = child.data();
        final name = data['name'] as String? ?? 'Child';
        final age = (data['age'] as num?)?.toInt() ?? 0;

        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14),
            border: Border.all(color: sage.withValues(alpha: 0.45)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.face_rounded, color: teal, size: 19),
              const SizedBox(width: 7),
              Text(
                '$name · $age yrs',
                style: GoogleFonts.nunito(
                  color: dark,
                  fontWeight: FontWeight.w700,
                  fontSize: 13,
                ),
              ),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildActivitySummary(
    List<QueryDocumentSnapshot<Map<String, dynamic>>> children,
  ) {
    if (_activityViewModel.isLoading) {
      return const Center(child: CircularProgressIndicator(color: teal));
    }

    if (_activityViewModel.errorMessage != null) {
      return _buildMessageCard(_activityViewModel.errorMessage!);
    }

    if (_activityViewModel.activities.isEmpty) {
      return _buildMessageCard('No published activities are available yet.');
    }

    final childAges = children
        .map((child) => (child.data()['age'] as num?)?.toInt() ?? 0)
        .toList();

    final suitable = childAges.isEmpty
        ? _activityViewModel.activities
        : _activityViewModel.activities.where((activity) {
            return childAges.every(
              (age) => age >= activity.minAge && age <= activity.maxAge,
            );
          }).toList();

    final displayed = suitable.take(3).toList();

    if (displayed.isEmpty) {
      return _buildMessageCard(
        'No activities currently match all your children’s ages. '
        'You can still explore the activity library.',
      );
    }

    return Column(
      children: displayed.map((activity) {
        return Container(
          margin: const EdgeInsets.only(bottom: 9),
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Row(
            children: [
              SizedBox(
                height: 64,
                width: 64,
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(12),
                  child: ColoredBox(
                    color: const Color(0xFFF5E9D5),
                    child: ActivityArtwork(
                      title: activity.title,
                      fallbackIcon: Icons.toys_rounded,
                      fallbackColor: terracotta,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      activity.title,
                      style: GoogleFonts.nunito(
                        color: dark,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    Text(
                      '${activity.categoryLabel} · ${activity.minutes} min',
                      style: GoogleFonts.nunito(
                        color: dark.withValues(alpha: 0.65),
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
              ),
              const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: teal),
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _buildSessionsList(
    List<QueryDocumentSnapshot<Map<String, dynamic>>> children,
  ) {
    if (_sessionViewModel.isLoading &&
        _sessionViewModel.sessions.isEmpty) {
      return const Center(child: CircularProgressIndicator(color: teal));
    }

    if (_sessionViewModel.errorMessage != null &&
        _sessionViewModel.sessions.isEmpty) {
      return _buildMessageCard(_sessionViewModel.errorMessage!);
    }

    if (_sessionViewModel.sessions.isEmpty) {
      return _buildMessageCard(
        'No sessions planned yet. Start with one small activity!',
      );
    }

    final childNames = {
      for (final child in children)
        child.id: child.data()['name'] as String? ?? 'Child',
    };

    return Column(
      children: _sessionViewModel.sessions.map((session) {
        final names = session.childIds
            .map((id) => childNames[id] ?? 'Child')
            .join(', ');

        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: sage.withValues(alpha: 0.3)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  SizedBox(
                    height: 68,
                    width: 68,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: ColoredBox(
                        color: const Color(0xFFF5E9D5),
                        child: ActivityArtwork(
                          title: session.activityTitle,
                          fallbackIcon: Icons.toys_rounded,
                          fallbackColor: terracotta,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      session.activityTitle,
                      style: GoogleFonts.fredoka(
                        color: dark,
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  PopupMenuButton<String>(
                    icon: const Icon(Icons.more_horiz_rounded, color: teal),
                    onSelected: (value) {
                      if (value == 'delete') _deleteSession(session);
                      if (value == 'edit') {
                        _openSessionForm(
                          children: children,
                          existingSession: session,
                        );
                      }
                    },
                    itemBuilder: (context) => const [
                      PopupMenuItem(value: 'edit', child: Text('Edit session')),
                      PopupMenuItem(value: 'delete', child: Text('Delete')),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 5),
              _sessionDetail(
                Icons.calendar_today_rounded,
                _formatDate(session.scheduledAt),
              ),
              const SizedBox(height: 5),
              _sessionDetail(
                Icons.access_time_rounded,
                '${_formatTime(session.scheduledAt)} · ${session.durationMinutes} min',
              ),
              if (names.isNotEmpty) ...[
                const SizedBox(height: 5),
                _sessionDetail(Icons.people_alt_rounded, names),
              ],
              if (session.notes.isNotEmpty) ...[
                const SizedBox(height: 10),
                Text(
                  session.notes,
                  style: GoogleFonts.nunito(
                    color: dark.withValues(alpha: 0.7),
                    fontSize: 12,
                  ),
                ),
              ],
            ],
          ),
        );
      }).toList(),
    );
  }

  Widget _sessionDetail(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 15, color: teal),
        const SizedBox(width: 7),
        Expanded(
          child: Text(
            text,
            style: GoogleFonts.nunito(
              color: dark.withValues(alpha: 0.75),
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildMessageCard(String message) {
    return Container(
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Text(
        message,
        style: GoogleFonts.nunito(color: dark, fontSize: 13),
      ),
    );
  }

  String _formatDate(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }

  String _formatTime(DateTime date) {
    final hour = date.hour % 12 == 0 ? 12 : date.hour % 12;
    final minute = date.minute.toString().padLeft(2, '0');
    return '$hour:$minute ${date.hour >= 12 ? 'PM' : 'AM'}';
  }
}

class _SessionForm extends StatefulWidget {
  final List<QueryDocumentSnapshot<Map<String, dynamic>>> children;
  final List<ActivityModel> activities;
  final SessionViewModel viewModel;
  final SessionModel? existingSession;

  const _SessionForm({
    required this.children,
    required this.activities,
    required this.viewModel,
    this.existingSession,
  });

  @override
  State<_SessionForm> createState() => _SessionFormState();
}

class _SessionFormState extends State<_SessionForm> {
  static const Color cream = Color(0xFFFAF7F1);
  static const Color teal = Color(0xFF5D8A85);
  static const Color dark = Color(0xFF354B46);

  final TextEditingController _notesController = TextEditingController();

  late Set<String> _selectedChildIds;
  ActivityModel? _selectedActivity;
  late DateTime _selectedDate;
  late TimeOfDay _selectedTime;
  late int _duration;

  bool _showAllActivities = false;
  String? _validationMessage;

  bool get _isEditing => widget.existingSession != null;

  @override
  void initState() {
    super.initState();

    final existing = widget.existingSession;
    _selectedChildIds = existing == null
        ? <String>{}
        : existing.childIds.toSet();

    _selectedActivity = widget.activities.cast<ActivityModel?>().firstWhere(
          (activity) => activity?.id == existing?.activityId,
          orElse: () => null,
        );

    final scheduled = existing?.scheduledAt ?? DateTime.now();
    _selectedDate = DateTime(scheduled.year, scheduled.month, scheduled.day);
    _selectedTime = TimeOfDay.fromDateTime(scheduled);
    _duration = existing?.durationMinutes ??
        (_selectedActivity?.minutes ?? 20);

    _notesController.text = existing?.notes ?? '';
  }

  @override
  void dispose() {
    _notesController.dispose();
    super.dispose();
  }

  List<int> get _selectedAges => widget.children
      .where((child) => _selectedChildIds.contains(child.id))
      .map((child) => (child.data()['age'] as num?)?.toInt() ?? 0)
      .toList();

  List<ActivityModel> get _suitableActivities {
    if (_selectedAges.isEmpty) return widget.activities;

    return widget.activities.where((activity) {
      final agesMatch = _selectedAges.every(
        (age) => age >= activity.minAge && age <= activity.maxAge,
      );
      final groupMatches = _selectedChildIds.length >= activity.minPlayers &&
          _selectedChildIds.length <= activity.maxPlayers;

      return agesMatch && groupMatches;
    }).toList();
  }

  Future<void> _chooseDate() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: _selectedDate.isBefore(DateTime.now())
          ? DateTime.now()
          : _selectedDate,
      firstDate: DateTime.now(),
      lastDate: DateTime.now().add(const Duration(days: 365)),
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(
            primary: teal,
            surface: cream,
          ),
        ),
        child: child!,
      ),
    );

    if (selected != null) {
      setState(() => _selectedDate = selected);
    }
  }

  Future<void> _chooseTime() async {
    final selected = await showTimePicker(
      context: context,
      initialTime: _selectedTime,
      builder: (context, child) => Theme(
        data: Theme.of(context).copyWith(
          colorScheme: const ColorScheme.light(
            primary: teal,
            surface: cream,
          ),
        ),
        child: child!,
      ),
    );

    if (selected != null) {
      setState(() => _selectedTime = selected);
    }
  }

  Future<void> _saveSession() async {
    if (_selectedChildIds.isEmpty) {
      setState(() => _validationMessage = 'Choose at least one child.');
      return;
    }

    if (_selectedActivity == null) {
      setState(() => _validationMessage = 'Choose an activity.');
      return;
    }

    final activity = _selectedActivity!;
    final selectedCount = _selectedChildIds.length;

    if (_selectedAges.any(
      (age) => age < activity.minAge || age > activity.maxAge,
    )) {
      setState(() {
        _validationMessage =
            'This activity is not suitable for every selected child.';
      });
      return;
    }

    if (selectedCount < activity.minPlayers ||
        selectedCount > activity.maxPlayers) {
      setState(() {
        _validationMessage =
            'This activity supports ${activity.groupLabel}.';
      });
      return;
    }

    final scheduledAt = DateTime(
      _selectedDate.year,
      _selectedDate.month,
      _selectedDate.day,
      _selectedTime.hour,
      _selectedTime.minute,
    );

    if (scheduledAt.isBefore(DateTime.now())) {
      setState(() => _validationMessage = 'Choose a future date and time.');
      return;
    }

    bool success;

    if (_isEditing) {
      final updated = widget.existingSession!.copyWith(
        childIds: _selectedChildIds.toList(),
        activityId: activity.id,
        activityTitle: activity.title,
        scheduledAt: scheduledAt,
        durationMinutes: _duration,
        notes: _notesController.text.trim(),
        updatedAt: DateTime.now(),
      );

      success = await widget.viewModel.updateSession(updated);
    } else {
      final result = await widget.viewModel.createSession(
        childIds: _selectedChildIds.toList(),
        activityId: activity.id,
        activityTitle: activity.title,
        scheduledAt: scheduledAt,
        durationMinutes: _duration,
        notes: _notesController.text.trim(),
      );
      success = result != null;
    }

    if (!mounted) return;

    if (success) {
      Navigator.pop(context);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_isEditing ? 'Session updated!' : 'Session planned!'),
        ),
      );
    } else {
      setState(() {
        _validationMessage =
            widget.viewModel.errorMessage ?? 'Unable to save this session.';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final suitable = _suitableActivities;

    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(
          left: 20,
          right: 20,
          top: 12,
          bottom: MediaQuery.of(context).viewInsets.bottom + 20,
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  width: 42,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.black26,
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                _isEditing ? 'Edit your session' : 'Plan a session',
                style: GoogleFonts.fredoka(
                  color: dark,
                  fontSize: 25,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'Choose an activity and make a little time for fun.',
                style: GoogleFonts.nunito(color: dark.withValues(alpha: 0.7)),
              ),
              const SizedBox(height: 22),
              _label('1. Who is joining?'),
              const SizedBox(height: 9),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: widget.children.map((child) {
                  final data = child.data();
                  final name = data['name'] as String? ?? 'Child';
                  final age = (data['age'] as num?)?.toInt() ?? 0;
                  final selected = _selectedChildIds.contains(child.id);

                  return FilterChip(
                    selected: selected,
                    label: Text('$name · $age yrs'),
                    selectedColor: const Color(0xFFDDE9DD),
                    checkmarkColor: teal,
                    onSelected: (value) {
                      setState(() {
                        if (value) {
                          _selectedChildIds.add(child.id);
                        } else {
                          _selectedChildIds.remove(child.id);
                        }
                        _validationMessage = null;
                      });
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 22),
              _label('2. Choose an activity'),
              const SizedBox(height: 9),
              if (_selectedChildIds.isEmpty)
                _hint('Select children to see suitable activities.')
              else if (suitable.isEmpty)
                _hint('No activities match the selected ages and group size.')
              else
                Column(
                  children: [
                    ...(_showAllActivities
                            ? suitable
                            : suitable.take(4).toList())
                        .map(_activityOption),
                    if (suitable.length > 4)
                      TextButton(
                        onPressed: () => setState(
                          () => _showAllActivities = !_showAllActivities,
                        ),
                        child: Text(
                          _showAllActivities ? 'Show less' : 'See all activities',
                          style: const TextStyle(color: teal),
                        ),
                      ),
                  ],
                ),
              const SizedBox(height: 18),
              _label('3. When is your session?'),
              const SizedBox(height: 9),
              Row(
                children: [
                  Expanded(
                    child: _pickerTile(
                      Icons.calendar_month_rounded,
                      _formatDate(_selectedDate),
                      _chooseDate,
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _pickerTile(
                      Icons.access_time_rounded,
                      _selectedTime.format(context),
                      _chooseTime,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              _label('4. How long?'),
              Slider(
                value: _duration.toDouble(),
                min: 5,
                max: 120,
                divisions: 23,
                activeColor: teal,
                label: '$_duration min',
                onChanged: (value) {
                  setState(() => _duration = value.round());
                },
              ),
              Center(
                child: Text(
                  '$_duration minutes',
                  style: GoogleFonts.nunito(
                    color: teal,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
              const SizedBox(height: 18),
              _label('5. Any notes? (Optional)'),
              const SizedBox(height: 9),
              TextField(
                controller: _notesController,
                maxLines: 3,
                decoration: InputDecoration(
                  hintText: 'Materials to prepare, reminders, or little ideas...',
                  filled: true,
                  fillColor: Colors.white,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: BorderSide.none,
                  ),
                ),
              ),
              if (_validationMessage != null) ...[
                const SizedBox(height: 12),
                Text(
                  _validationMessage!,
                  style: const TextStyle(color: Colors.red, fontSize: 12),
                ),
              ],
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: FilledButton(
                  onPressed: widget.viewModel.isSaving ? null : _saveSession,
                  style: FilledButton.styleFrom(
                    backgroundColor: teal,
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                  ),
                  child: widget.viewModel.isSaving
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2,
                          ),
                        )
                      : Text(
                          _isEditing ? 'Save changes' : 'Save session',
                          style: GoogleFonts.nunito(
                            fontWeight: FontWeight.w800,
                            fontSize: 15,
                          ),
                        ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _label(String text) {
    return Text(
      text,
      style: GoogleFonts.fredoka(
        color: dark,
        fontSize: 17,
        fontWeight: FontWeight.w600,
      ),
    );
  }

  Widget _hint(String text) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13),
      ),
      child: Text(
        text,
        style: GoogleFonts.nunito(color: dark.withValues(alpha: 0.7)),
      ),
    );
  }

  Widget _activityOption(ActivityModel activity) {
    final selected = _selectedActivity?.id == activity.id;

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        color: selected ? const Color(0xFFE6EEE5) : Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: selected ? teal : Colors.transparent,
          width: 1.3,
        ),
      ),
      child: ListTile(
        dense: true,
        onTap: () {
          setState(() {
            _selectedActivity = activity;
            _duration = activity.minutes.clamp(5, 120);
            _validationMessage = null;
          });
        },
        leading: SizedBox(
          height: 56,
          width: 56,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: ColoredBox(
              color: const Color(0xFFF5E9D5),
              child: ActivityArtwork(
                title: activity.title,
                fallbackIcon: Icons.toys_rounded,
                fallbackColor: const Color(0xFFBA6D4D),
              ),
            ),
          ),
        ),
        trailing: Icon(
          selected ? Icons.check_circle_rounded : Icons.circle_outlined,
          color: selected ? teal : dark.withValues(alpha: 0.3),
        ),
        title: Text(
          activity.title,
          style: GoogleFonts.nunito(
            color: dark,
            fontWeight: FontWeight.w800,
          ),
        ),
        subtitle: Text(
          '${activity.categoryLabel} · ${activity.minutes} min · ${activity.groupLabel}',
          style: GoogleFonts.nunito(fontSize: 11, color: dark),
        ),
      ),
    );
  }

  Widget _pickerTile(IconData icon, String text, VoidCallback onTap) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(13),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 15),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(13),
        ),
        child: Row(
          children: [
            Icon(icon, size: 18, color: teal),
            const SizedBox(width: 8),
            Expanded(
              child: Text(
                text,
                style: GoogleFonts.nunito(
                  color: dark,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _formatDate(DateTime date) {
    const months = [
      'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}
