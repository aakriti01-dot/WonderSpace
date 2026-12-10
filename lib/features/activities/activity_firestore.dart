part of 'activity_library.dart';

class _ActivityStore {
  _ActivityStore(this.firestore);

  final FirebaseFirestore firestore;

  CollectionReference<Map<String, dynamic>> get _documents =>
      firestore.collection('activities');

  Future<void> seedDemoCatalogue(List<_Activity> activities) async {
    final marker = firestore.collection('activitySetup').doc('catalogue');
    final references = {
      for (var i = 0; i < activities.length; i++)
        activities[i].title: _documents.doc('sample-${i + 1}'),
    };

    await firestore.runTransaction<void>((transaction) async {
      if ((await transaction.get(marker)).exists) return;

      for (final activity in activities) {
        transaction.set(
          references[activity.title]!,
          _encode(
            activity,
            _Publication.published,
            1,
            references[activity.relatedTitle]?.id,
          ),
        );
      }
      transaction.set(marker, {'seededAt': FieldValue.serverTimestamp()});
    });
  }

  Future<List<_ActivityEntry>> load({required bool manager}) async {
    final query = manager
        ? _documents
        : _documents.where('status', isEqualTo: _Publication.published.name);
    final snapshot = await query.get(const GetOptions(source: Source.server));
    final titles = {
      for (final doc in snapshot.docs) doc.id: doc.data()['title'] as String,
    };

    final entries = [
      for (final doc in snapshot.docs)
        _ActivityEntry(
          _decode(doc.data(), titles),
          _Publication.values.byName(doc.data()['status'] as String),
          id: doc.id,
          revision: doc.data()['revision'] as int,
        ),
    ];
    entries.sort(
      (first, second) => first.activity.title.compareTo(second.activity.title),
    );
    return entries;
  }

  Future<void> save(
    _ActivityEntry entry,
    _Activity activity,
    _Publication status,
    List<_ActivityEntry> catalogue,
  ) async {
    final relatedTitle = activity.relatedTitle;
    String? relatedId;
    if (relatedTitle != null) {
      for (final candidate in catalogue) {
        if (candidate.activity.title == relatedTitle) {
          relatedId = candidate.id;
          break;
        }
      }
      if (relatedId == null) {
        throw StateError(
          'The related game has changed. Open the editor again.',
        );
      }
    }

    final id = entry.id;
    if (id == null) {
      final reference = _documents.doc();
      await reference.set(_encode(activity, status, 1, relatedId));
      entry.id = reference.id;
      entry.revision = 1;
      return;
    }

    final reference = _documents.doc(id);
    final expected = entry.revision;
    final next = expected + 1;
    await firestore.runTransaction<void>((transaction) async {
      final saved = await transaction.get(reference);
      if (saved.data()?['revision'] != expected) {
        throw StateError(
          'This activity changed in another session. Reload and try again.',
        );
      }
      transaction.set(reference, _encode(activity, status, next, relatedId));
    });
    entry.revision = next;
  }

  Map<String, Object?> _encode(
    _Activity activity,
    _Publication status,
    int revision,
    String? relatedId,
  ) => {
    'title': activity.title,
    'library': activity.library.name,
    'setting': activity.setting.name,
    'minAge': activity.minAge,
    'maxAge': activity.maxAge,
    'minutes': activity.minutes,
    'minPlayers': activity.minPlayers,
    'maxPlayers': activity.maxPlayers,
    'materials': activity.materials.join('\n'),
    'instructions': activity.instructions.join('\n'),
    'story': activity.story,
    'relatedId': relatedId,
    'status': status.name,
    'revision': revision,
    'updatedAt': FieldValue.serverTimestamp(),
  };

  List<String> _lines(String text) => text.isEmpty ? [] : text.split('\n');

  _Activity _decode(Map<String, dynamic> data, Map<String, String> titles) {
    return _Activity(
      title: data['title'] as String,
      library: _Library.values.byName(data['library'] as String),
      setting: _Setting.values.byName(data['setting'] as String),
      minAge: data['minAge'] as int,
      maxAge: data['maxAge'] as int,
      minutes: data['minutes'] as int,
      minPlayers: data['minPlayers'] as int,
      maxPlayers: data['maxPlayers'] as int,
      materials: _lines(data['materials'] as String),
      instructions: _lines(data['instructions'] as String),
      story: data['story'] as String?,
      relatedTitle: titles[data['relatedId']],
    );
  }
}
