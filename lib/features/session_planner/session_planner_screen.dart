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
  static const Color dark = Color(0xFF354B46);
  static const Color sage = Color(0xFFE5F0E6);
  static const Color peach = Color(0xFFFFEBDD);
  static const Color lavender = Color(0xFFEAE8F6);
  static const Color yellow = Color(0xFFFFF0C9);

  final ChildService _childService = ChildService();
  late final ActivityViewModel _activityViewModel;
  late final SessionViewModel _sessionViewModel;

  DateTime _selectedDate = DateTime.now();
  int _weekOffset = 0;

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

  DateTime _dateOnly(DateTime date) {
    return DateTime(date.year, date.month, date.day);
  }

  bool _isSameDay(DateTime first, DateTime second) {
    return first.year == second.year &&
        first.month == second.month &&
        first.day == second.day;
  }

  DateTime get _weekStart {
    final today = _dateOnly(DateTime.now());
    final monday = today.subtract(Duration(days: today.weekday - 1));
    return monday.add(Duration(days: _weekOffset * 7));
  }

  List<DateTime> get _weekDays {
    return List.generate(7, (index) => _weekStart.add(Duration(days: index)));
  }

  Future<void> _openSessionForm({
    required List<QueryDocumentSnapshot<Map<String, dynamic>>> children,
    SessionModel? existingSession,
    ActivityModel? initialActivity,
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
        initialActivity: initialActivity,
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
          style: GoogleFonts.fredoka(color: dark, fontWeight: FontWeight.w600),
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
          'My Planner',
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
            padding: const EdgeInsets.fromLTRB(18, 8, 18, 30),
            children: [
              _buildHeader(),
              const SizedBox(height: 20),
              _buildChildrenSection(children, snapshot),
              const SizedBox(height: 24),
              _buildCalendar(),
              const SizedBox(height: 24),
              _buildDailySchedule(children),
              const SizedBox(height: 25),
              _buildActivityIdeas(children),
              const SizedBox(height: 24),
              _buildAddButton(children),
            ],
          );
        },
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.fromLTRB(19, 17, 19, 17),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFFE3F0E7), Color(0xFFFFEBDD)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'YOUR LITTLE ADVENTURES',
                  style: GoogleFonts.nunito(
                    color: teal,
                    fontSize: 9,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.1,
                  ),
                ),
                const SizedBox(height: 7),
                Text(
                  'A week full of wonder.',
                  style: GoogleFonts.fredoka(
                    color: dark,
                    fontSize: 23,
                    height: 1.15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Plan special moments, one day at a time.',
                  style: GoogleFonts.nunito(
                    color: dark.withValues(alpha: 0.75),
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          SizedBox(
            width: 91,
            height: 91,
            child: Stack(
              clipBehavior: Clip.none,
              children: [
                Positioned(
                  left: 7,
                  top: 9,
                  child: Transform.rotate(
                    angle: -0.10,
                    child: Container(
                      width: 61,
                      height: 70,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(13),
                        boxShadow: [
                          BoxShadow(
                            color: dark.withValues(alpha: 0.10),
                            blurRadius: 8,
                            offset: const Offset(2, 4),
                          ),
                        ],
                      ),
                      child: const Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.calendar_month_rounded,
                            color: teal,
                            size: 27,
                          ),
                          SizedBox(height: 5),
                          Icon(
                            Icons.check_circle_rounded,
                            color: Color(0xFF8EAD91),
                            size: 17,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 0,
                  bottom: 5,
                  child: Container(
                    width: 35,
                    height: 35,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFDDAE),
                      borderRadius: BorderRadius.circular(11),
                      border: Border.all(color: Colors.white, width: 2),
                    ),
                    child: const Icon(
                      Icons.palette_rounded,
                      color: terracotta,
                      size: 19,
                    ),
                  ),
                ),
                const Positioned(
                  top: 0,
                  right: 4,
                  child: Icon(
                    Icons.auto_awesome_rounded,
                    color: Color(0xFFD9AE54),
                    size: 19,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChildrenSection(
    List<QueryDocumentSnapshot<Map<String, dynamic>>> children,
    AsyncSnapshot<QuerySnapshot<Map<String, dynamic>>> snapshot,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Planning for',
              style: GoogleFonts.fredoka(
                color: dark,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Spacer(),
            Text(
              '${children.length} ${children.length == 1 ? 'child' : 'children'}',
              style: GoogleFonts.nunito(
                color: teal,
                fontSize: 11,
                fontWeight: FontWeight.w800,
              ),
            ),
          ],
        ),
        const SizedBox(height: 9),
        if (snapshot.connectionState == ConnectionState.waiting &&
            !snapshot.hasData)
          const LinearProgressIndicator(color: teal)
        else if (snapshot.hasError)
          _buildMessageCard('Unable to load child profiles.')
        else if (children.isEmpty)
          _buildMessageCard('Add a child profile before planning a session.')
        else
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: children.map((child) {
                final data = child.data();
                final name = data['name'] as String? ?? 'Child';
                final age = (data['age'] as num?)?.toInt() ?? 0;
                final initial = name.trim().isEmpty
                    ? '?'
                    : name.trim()[0].toUpperCase();

                return Container(
                  margin: const EdgeInsets.only(right: 9),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 11,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: teal.withValues(alpha: 0.15)),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 32,
                        height: 32,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: sage,
                          borderRadius: BorderRadius.circular(11),
                        ),
                        child: Text(
                          initial,
                          style: GoogleFonts.fredoka(
                            color: teal,
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            name,
                            style: GoogleFonts.nunito(
                              color: dark,
                              fontSize: 11,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            '$age years',
                            style: GoogleFonts.nunito(
                              color: dark.withValues(alpha: 0.6),
                              fontSize: 9,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),
      ],
    );
  }

  Widget _buildCalendar() {
    final monthYear = '${_monthName(_weekStart.month)} ${_weekStart.year}';

    return Container(
      padding: const EdgeInsets.fromLTRB(14, 15, 14, 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: teal.withValues(alpha: 0.12)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                'Your week',
                style: GoogleFonts.fredoka(
                  color: dark,
                  fontSize: 19,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const Spacer(),
              IconButton(
                visualDensity: VisualDensity.compact,
                onPressed: () {
                  setState(() {
                    _weekOffset--;
                    _selectedDate = _weekStart.add(
                      Duration(days: DateTime.now().weekday - 1),
                    );
                  });
                },
                icon: const Icon(Icons.chevron_left_rounded),
                color: teal,
              ),
              Text(
                monthYear,
                style: GoogleFonts.nunito(
                  color: dark,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
              IconButton(
                visualDensity: VisualDensity.compact,
                onPressed: () {
                  setState(() {
                    _weekOffset++;
                    _selectedDate = _weekStart.add(
                      Duration(days: DateTime.now().weekday - 1),
                    );
                  });
                },
                icon: const Icon(Icons.chevron_right_rounded),
                color: teal,
              ),
            ],
          ),
          const SizedBox(height: 9),
          Row(
            children: _weekDays.map((date) {
              final selected = _isSameDay(date, _selectedDate);
              final today = _isSameDay(date, DateTime.now());

              return Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _selectedDate = date),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    margin: const EdgeInsets.symmetric(horizontal: 2),
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                      color: selected ? teal : (today ? sage : cream),
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: selected ? teal : Colors.transparent,
                      ),
                    ),
                    child: Column(
                      children: [
                        Text(
                          _weekdayName(date.weekday),
                          style: GoogleFonts.nunito(
                            color: selected
                                ? Colors.white
                                : dark.withValues(alpha: 0.6),
                            fontSize: 9,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(height: 7),
                        Text(
                          '${date.day}',
                          style: GoogleFonts.fredoka(
                            color: selected ? Colors.white : dark,
                            fontSize: 18,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Container(
                          width: 5,
                          height: 5,
                          decoration: BoxDecoration(
                            color: selected
                                ? Colors.white
                                : (today ? teal : Colors.transparent),
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }).toList(),
          ),
          const SizedBox(height: 11),
          Row(
            children: [
              const Icon(Icons.event_available_rounded, size: 15, color: teal),
              const SizedBox(width: 6),
              Text(
                _formatDate(_selectedDate),
                style: GoogleFonts.nunito(
                  color: dark,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const Spacer(),
              if (_weekOffset != 0)
                TextButton(
                  onPressed: () {
                    setState(() {
                      _weekOffset = 0;
                      _selectedDate = DateTime.now();
                    });
                  },
                  child: const Text(
                    'Today',
                    style: TextStyle(color: teal, fontSize: 11),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDailySchedule(
    List<QueryDocumentSnapshot<Map<String, dynamic>>> children,
  ) {
    if (_sessionViewModel.isLoading && _sessionViewModel.sessions.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(25),
          child: CircularProgressIndicator(color: teal),
        ),
      );
    }

    if (_sessionViewModel.errorMessage != null &&
        _sessionViewModel.sessions.isEmpty) {
      return _buildMessageCard(_sessionViewModel.errorMessage!);
    }

    final childNames = {
      for (final child in children)
        child.id: child.data()['name'] as String? ?? 'Child',
    };

    final weekSessions = _sessionViewModel.sessions.where((session) {
      final day = _dateOnly(session.scheduledAt);
      return !day.isBefore(_weekStart) &&
          day.isBefore(_weekStart.add(const Duration(days: 7)));
    }).toList()..sort((a, b) => a.scheduledAt.compareTo(b.scheduledAt));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'Planned activities',
              style: GoogleFonts.fredoka(
                color: dark,
                fontSize: 20,
                fontWeight: FontWeight.w600,
              ),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              decoration: BoxDecoration(
                color: peach,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                '${weekSessions.length} ${weekSessions.length == 1 ? 'activity' : 'activities'}',
                style: GoogleFonts.nunito(
                  color: terracotta,
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          'Your little plans, organised day by day.',
          style: GoogleFonts.nunito(
            color: dark.withValues(alpha: 0.6),
            fontSize: 11,
          ),
        ),
        const SizedBox(height: 13),
        if (weekSessions.isEmpty)
          _buildEmptyDay()
        else
          ..._weekDays.map((date) {
            final sessionsForDay = weekSessions
                .where((session) => _isSameDay(session.scheduledAt, date))
                .toList();

            final selected = _isSameDay(date, _selectedDate);

            if (sessionsForDay.isEmpty && !selected) {
              return const SizedBox.shrink();
            }

            return Container(
              margin: const EdgeInsets.only(bottom: 12),
              padding: const EdgeInsets.fromLTRB(11, 11, 11, 2),
              decoration: BoxDecoration(
                color: selected ? const Color(0xFFEAF2EC) : Colors.white,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: selected
                      ? teal.withValues(alpha: 0.35)
                      : teal.withValues(alpha: 0.10),
                  width: selected ? 1.3 : 1,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 9,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          color: selected ? teal : cream,
                          borderRadius: BorderRadius.circular(9),
                        ),
                        child: Text(
                          _weekdayName(date.weekday),
                          style: GoogleFonts.nunito(
                            color: selected ? Colors.white : dark,
                            fontSize: 9,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '${_monthName(date.month)} ${date.day}',
                        style: GoogleFonts.fredoka(
                          color: dark,
                          fontSize: 14,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      if (selected) ...[
                        const SizedBox(width: 7),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 7,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                          ),
                          child: Text(
                            'SELECTED',
                            style: GoogleFonts.nunito(
                              color: teal,
                              fontSize: 8,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                        ),
                      ],
                      const Spacer(),
                      Text(
                        '${sessionsForDay.length} ${sessionsForDay.length == 1 ? 'plan' : 'plans'}',
                        style: GoogleFonts.nunito(
                          color: dark.withValues(alpha: 0.55),
                          fontSize: 9,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  if (sessionsForDay.isEmpty)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Text(
                        'No activities planned yet.',
                        style: GoogleFonts.nunito(
                          color: dark.withValues(alpha: 0.55),
                          fontSize: 11,
                        ),
                      ),
                    )
                  else
                    ...sessionsForDay.map(
                      (session) =>
                          _buildTimetableEntry(session, childNames, children),
                    ),
                ],
              ),
            );
          }),
      ],
    );
  }

  Widget _buildEmptyDay() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 25),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(19),
        border: Border.all(color: teal.withValues(alpha: 0.12)),
      ),
      child: Column(
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: sage,
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Icon(Icons.event_note_rounded, color: teal, size: 25),
          ),
          const SizedBox(height: 11),
          Text(
            'Nothing planned for this day',
            style: GoogleFonts.fredoka(
              color: dark,
              fontSize: 17,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            'Make space for a little adventure.',
            textAlign: TextAlign.center,
            style: GoogleFonts.nunito(
              color: dark.withValues(alpha: 0.6),
              fontSize: 11,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTimetableEntry(
    SessionModel session,
    Map<String, String> childNames,
    List<QueryDocumentSnapshot<Map<String, dynamic>>> children,
  ) {
    const backgrounds = [sage, peach, lavender, yellow];
    const accents = [
      Color(0xFF719477),
      Color(0xFFC47B59),
      Color(0xFF8982B5),
      Color(0xFFC29A43),
    ];

    final index = _sessionViewModel.sessions.indexOf(session);
    final background = backgrounds[index % backgrounds.length];
    final accent = accents[index % accents.length];

    final names = session.childIds
        .map((id) => childNames[id] ?? 'Child')
        .join(', ');

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(11),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: accent.withValues(alpha: 0.18)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            width: 61,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  _formatTime(session.scheduledAt),
                  style: GoogleFonts.fredoka(
                    color: accent,
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${session.durationMinutes} min',
                  style: GoogleFonts.nunito(
                    color: dark.withValues(alpha: 0.6),
                    fontSize: 9,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 7),
                Container(
                  width: 35,
                  height: 3,
                  decoration: BoxDecoration(
                    color: accent.withValues(alpha: 0.45),
                    borderRadius: BorderRadius.circular(5),
                  ),
                ),
              ],
            ),
          ),
          Container(width: 1, height: 65, color: accent.withValues(alpha: 0.2)),
          const SizedBox(width: 11),
          Container(
            width: 65,
            height: 65,
            padding: const EdgeInsets.all(3),
            decoration: BoxDecoration(
              color: background,
              borderRadius: BorderRadius.circular(13),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: ActivityArtwork(
                title: session.activityTitle,
                fallbackIcon: Icons.toys_rounded,
                fallbackColor: accent,
              ),
            ),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  session.activityTitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.fredoka(
                    color: dark,
                    fontSize: 15,
                    height: 1.15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  names.isEmpty ? 'Little explorers' : names,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.nunito(
                    color: dark.withValues(alpha: 0.65),
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                if (session.notes.isNotEmpty) ...[
                  const SizedBox(height: 4),
                  Text(
                    session.notes,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: GoogleFonts.nunito(color: accent, fontSize: 9),
                  ),
                ],
              ],
            ),
          ),
          PopupMenuButton<String>(
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints(minWidth: 40, minHeight: 40),
            icon: Icon(
              Icons.more_vert_rounded,
              color: dark.withValues(alpha: 0.55),
              size: 20,
            ),
            onSelected: (value) {
              if (value == 'delete') {
                _deleteSession(session);
              } else if (value == 'edit') {
                _openSessionForm(children: children, existingSession: session);
              }
            },
            itemBuilder: (context) => const [
              PopupMenuItem(value: 'edit', child: Text('Edit session')),
              PopupMenuItem(value: 'delete', child: Text('Delete')),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildActivityIdeas(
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

    final suggestions = suitable.take(3).toList();

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Activity ideas',
          style: GoogleFonts.fredoka(
            color: dark,
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          'A little inspiration for your next adventure.',
          style: GoogleFonts.nunito(
            color: dark.withValues(alpha: 0.6),
            fontSize: 11,
          ),
        ),
        const SizedBox(height: 12),
        if (suggestions.isEmpty)
          _buildMessageCard(
            'No activities match all your children’s ages right now.',
          )
        else
          ...suggestions.map((activity) {
            return Container(
              margin: const EdgeInsets.only(bottom: 10),
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(17),
                border: Border.all(color: teal.withValues(alpha: 0.12)),
              ),
              child: Row(
                children: [
                  Container(
                    width: 76,
                    height: 76,
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      color: sage,
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: ActivityArtwork(
                        title: activity.title,
                        fallbackIcon: Icons.toys_rounded,
                        fallbackColor: teal,
                      ),
                    ),
                  ),
                  const SizedBox(width: 11),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          activity.categoryLabel.toUpperCase(),
                          style: GoogleFonts.nunito(
                            color: teal,
                            fontSize: 8,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.6,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          activity.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.fredoka(
                            color: dark,
                            fontSize: 15,
                            height: 1.15,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          '${activity.minutes} min  ·  Ages ${activity.minAge}–${activity.maxAge}',
                          style: GoogleFonts.nunito(
                            color: dark.withValues(alpha: 0.6),
                            fontSize: 9,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 5),
                  TextButton(
                    onPressed: children.isEmpty
                        ? null
                        : () => _openSessionForm(
                            children: children,
                            initialActivity: activity,
                          ),
                    style: TextButton.styleFrom(
                      foregroundColor: teal,
                      padding: const EdgeInsets.symmetric(horizontal: 7),
                    ),
                    child: Text(
                      'Plan this',
                      style: GoogleFonts.nunito(
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
      ],
    );
  }

  Widget _buildAddButton(
    List<QueryDocumentSnapshot<Map<String, dynamic>>> children,
  ) {
    final disabled =
        children.isEmpty ||
        _activityViewModel.isLoading ||
        _activityViewModel.activities.isEmpty;

    return SizedBox(
      height: 52,
      child: FilledButton.icon(
        onPressed: disabled ? null : () => _openSessionForm(children: children),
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
          'Plan a new adventure',
          style: GoogleFonts.nunito(fontWeight: FontWeight.w800, fontSize: 14),
        ),
      ),
    );
  }

  Widget _buildMessageCard(String message) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Text(
        message,
        style: GoogleFonts.nunito(color: dark, fontSize: 12),
      ),
    );
  }

  String _weekdayName(int weekday) {
    const names = ['MON', 'TUE', 'WED', 'THU', 'FRI', 'SAT', 'SUN'];
    return names[weekday - 1];
  }

  String _monthName(int month) {
    const names = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return names[month - 1];
  }

  String _formatDate(DateTime date) {
    return '${_monthName(date.month)} ${date.day}, ${date.year}';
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
  final ActivityModel? initialActivity;

  const _SessionForm({
    required this.children,
    required this.activities,
    required this.viewModel,
    this.existingSession,
    this.initialActivity,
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

    _selectedActivity = existing != null
        ? widget.activities.cast<ActivityModel?>().firstWhere(
            (activity) => activity?.id == existing.activityId,
            orElse: () => null,
          )
        : widget.initialActivity;

    final scheduled =
        existing?.scheduledAt ??
        DateTime.now().add(const Duration(minutes: 15));
    _selectedDate = DateTime(scheduled.year, scheduled.month, scheduled.day);
    _selectedTime = TimeOfDay.fromDateTime(scheduled);
    _duration = existing?.durationMinutes ?? (_selectedActivity?.minutes ?? 20);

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
      final groupMatches =
          _selectedChildIds.length >= activity.minPlayers &&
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
          colorScheme: const ColorScheme.light(primary: teal, surface: cream),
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
          colorScheme: const ColorScheme.light(primary: teal, surface: cream),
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
        _validationMessage = 'This activity supports ${activity.groupLabel}.';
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
                _isEditing
                    ? 'Edit your session'
                    : widget.initialActivity != null
                    ? 'Plan ${widget.initialActivity!.title}'
                    : 'Plan a session',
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
                          _showAllActivities
                              ? 'Show less'
                              : 'See all activities',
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
                  hintText:
                      'Materials to prepare, reminders, or little ideas...',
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
          style: GoogleFonts.nunito(color: dark, fontWeight: FontWeight.w800),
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
      'Jan',
      'Feb',
      'Mar',
      'Apr',
      'May',
      'Jun',
      'Jul',
      'Aug',
      'Sep',
      'Oct',
      'Nov',
      'Dec',
    ];
    return '${months[date.month - 1]} ${date.day}, ${date.year}';
  }
}
