import 'package:cloud_firestore/cloud_firestore.dart';

class ActivityRecord {
  ActivityRecord({required this.id, required Map<String, Object?> fields})
    : fields = Map.unmodifiable({...fields, 'id': id});

  final String id;
  final Map<String, Object?> fields;

  String? get title => fields['title'] is String ? fields['title'] as String : null;
  int? get minutes => fields['minutes'] is int ? fields['minutes'] as int : null;
}

class PublishedActivityRepository {
  PublishedActivityRepository(this.firestore);

  final FirebaseFirestore firestore;

  CollectionReference<Map<String, dynamic>> get documents =>
      firestore.collection('activities');

  Query<Map<String, dynamic>> get published =>
      documents.where('isPublished', isEqualTo: true);

  Stream<List<ActivityRecord>> watch() => published.snapshots().map(
    (snapshot) => [
      for (final doc in snapshot.docs)
        ActivityRecord(id: doc.id, fields: doc.data()),
    ],
  );
}
