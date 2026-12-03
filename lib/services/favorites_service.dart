
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/favorite_model.dart';

class FavoritesService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Get the current user's favorites collection
  CollectionReference<Map<String, dynamic>> get _favoritesCollection {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception('Please log in to access favorites.');
    }

    return _firestore
        .collection('users')
        .doc(user.uid)
        .collection('favorites');
  }

  // Add a favorite
  Future<void> addFavorite({
    required String itemId,
    required String title,
    required String itemType,
    String imageUrl = '',
  }) async {
    if (itemId.trim().isEmpty) {
      throw ArgumentError('Item ID cannot be empty.');
    }

    final favorite = Favorite(
      itemId: itemId,
      title: title,
      itemType: itemType,
      imageUrl: imageUrl,
    );

    await _favoritesCollection.doc(itemId).set(
      favorite.toMap(),
      SetOptions(merge: true),
    );
  }

  // Remove a favorite
  Future<void> removeFavorite(String itemId) async {
    await _favoritesCollection.doc(itemId).delete();
  }

  // Get all favorites in real time
  Stream<List<Favorite>> getFavorites() {
    return _favoritesCollection
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => Favorite.fromMap(doc.data()))
          .toList();
    });
  }

  // Check whether an item is already a favorite
  Future<bool> isFavorite(String itemId) async {
    final document = await _favoritesCollection.doc(itemId).get();
    return document.exists;
  }
}
