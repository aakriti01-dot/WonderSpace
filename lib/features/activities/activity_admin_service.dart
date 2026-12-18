
part of 'activity_library.dart';

class ActivityAdminService {
  ActivityAdminService(this.firestore);

  final FirebaseFirestore firestore;

  late final _ActivityStore _store = _ActivityStore(firestore);

  Future<List<Map<String, dynamic>>> loadActivities() async {
    final entries = await _store.load(manager: true);

    return entries.map((entry) {
      final activity = entry.activity;

      return {
        'id': entry.id,
        'revision': entry.revision,
        'title': activity.title,
        'library': activity.library.name,
        'category': activity.library.label,
        'setting': activity.setting.name,
        'minAge': activity.minAge,
        'maxAge': activity.maxAge,
        'minutes': activity.minutes,
        'minPlayers': activity.minPlayers,
        'maxPlayers': activity.maxPlayers,
        'materials': activity.materials.join('\n'),
        'instructions': activity.instructions.join('\n'),
        'story': activity.story ?? '',
        'status': entry.status.name,
        'isPublished': entry.status == _Publication.published,
        'ageRange': '${activity.minAge}–${activity.maxAge} years',
        'duration': '${activity.minutes} minutes',
      };
    }).toList();
  }

  Future<void> saveActivity(Map<String, dynamic> data) async {
    final entries = await _store.load(manager: true);

    final id = data['id'] as String?;

    final existingEntry = id == null
        ? null
        : entries.where((entry) => entry.id == id).firstOrNull;

    if (id != null && existingEntry == null) {
      throw StateError('This activity no longer exists.');
    }

    final activity = _Activity(
      title: (data['title'] as String).trim(),
      library: _Library.values.byName(data['library'] as String),
      setting: _Setting.values.byName(data['setting'] as String),
      minAge: data['minAge'] as int,
      maxAge: data['maxAge'] as int,
      minutes: data['minutes'] as int,
      minPlayers: data['minPlayers'] as int,
      maxPlayers: data['maxPlayers'] as int,
      materials: _splitLines(data['materials'] as String? ?? ''),
      instructions: _splitLines(data['instructions'] as String? ?? ''),
      story: (data['story'] as String? ?? '').trim().isEmpty
          ? null
          : (data['story'] as String).trim(),
    );

    final status = _Publication.values.byName(
      data['status'] as String? ?? 'draft',
    );

    final entry = existingEntry ?? _ActivityEntry(activity, status);

    await _store.save(entry, activity, status, entries);
  }

  Future<void> updateStatus(
      String id,
      String newStatus,
      ) async {
    final entries = await _store.load(manager: true);

    final entry = entries.where((item) => item.id == id).firstOrNull;

    if (entry == null) {
      throw StateError('This activity no longer exists.');
    }

    final status = _Publication.values.byName(newStatus);

    await _store.save(entry, entry.activity, status, entries);
  }

  List<String> _splitLines(String value) {
    return value
        .split('\n')
        .map((line) => line.trim())
        .where((line) => line.isNotEmpty)
        .toList();
  }
}
