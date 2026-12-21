import 'package:cloud_firestore/cloud_firestore.dart';

class Favorite {
  final String itemId;
  final String title;
  final String itemType;
  final String imageUrl;
  final Timestamp? createdAt;

  const Favorite({
    required this.itemId,
    required this.title,
    required this.itemType,
    this.imageUrl = '',
    this.createdAt,
  });

  // Convert Firestore data into a Favorite object.
  factory Favorite.fromMap(Map<String, dynamic> map) {
    return Favorite(
      itemId: map['itemId'] as String? ?? '',
      title: map['title'] as String? ?? 'Untitled',
      itemType: map['itemType'] as String? ?? 'story',
      imageUrl: map['imageUrl'] as String? ?? '',
      createdAt: map['createdAt'] as Timestamp?,
    );
  }

  // Convert a Favorite object into Firestore data.
  Map<String, dynamic> toMap() {
    return {
      'itemId': itemId,
      'title': title,
      'itemType': itemType,
      'imageUrl': imageUrl,
      'createdAt': createdAt ?? FieldValue.serverTimestamp(),
    };
  }
}
