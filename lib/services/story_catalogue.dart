import 'package:cloud_firestore/cloud_firestore.dart';

import '../screens/story_library_screen.dart';

class FirestoreStoryCatalogue {
  const FirestoreStoryCatalogue(this.firestore);

  final FirebaseFirestore firestore;

  Stream<List<StoryLibraryStory>> watchPublished() {
    return firestore
        .collection('stories')
        .where('status', isEqualTo: 'published')
        .snapshots()
        .map((snapshot) {
          final records = snapshot.docs.map(_decode).toList()
            ..sort((a, b) {
              final order = a.order.compareTo(b.order);
              if (order != 0) return order;
              return a.story.id.compareTo(b.story.id);
            });
          return List<StoryLibraryStory>.unmodifiable(records.map((record) => record.story));
        });
  }

  ({StoryLibraryStory story, int order}) _decode(
    QueryDocumentSnapshot<Map<String, dynamic>> doc,
  ) {
    final data = doc.data();
    Never invalid(String field) =>
        throw FormatException('Story ${doc.id} has an invalid $field.');

    String text(String name) {
      final value = data[name];
      if (value is! String || value.trim().isEmpty) invalid(name);
      return value.trim();
    }

    final categoryName = text('category');
    final category = StoryLibraryCategory.values.asNameMap()[categoryName];
    if (category == null) invalid('category');

    final minutes = data['readMinutes'];
    if (minutes is! int || minutes < 1) invalid('readMinutes');
    final order = data['order'];
    if (order is! int || order < 0) invalid('order');

    final body = data['paragraphs'];
    if (body is! List || body.isEmpty ||
        body.any((line) => line is! String || line.trim().isEmpty)) {
      invalid('paragraphs');
    }

    final illustration = text('illustration');
    if (!RegExp(r'^[a-z0-9-]+$').hasMatch(illustration)) invalid('illustration');

    return (
      order: order,
      story: StoryLibraryStory(
        id: doc.id,
        title: text('title'),
        category: category,
        description: text('description'),
        illustration: illustration,
        readMinutes: minutes,
        paragraphs: List<String>.unmodifiable(body.map((line) => (line as String).trim())),
      ),
    );
  }
}
