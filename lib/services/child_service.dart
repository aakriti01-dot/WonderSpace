
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class ChildService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Get the currently logged-in parent's UID.
  String get _parentId {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception('Please log in first.');
    }

    return user.uid;
  }

  // Reference to the parent's children collection.
  CollectionReference<Map<String, dynamic>> get _childrenCollection {
    return _firestore
        .collection('users')
        .doc(_parentId)
        .collection('children');
  }

  // Add a new child profile.
  Future<String> addChild({
    required String name,
    required int age,
    String? gender,
  }) async {
    if (name.trim().isEmpty) {
      throw Exception('Child name cannot be empty.');
    }

    if (age < 3 || age > 12) {
      throw Exception('Child age must be between 3 and 12.');
    }

    final doc = await _childrenCollection.add({
      'name': name.trim(),
      'age': age,
      'gender': gender,
      'createdAt': FieldValue.serverTimestamp(),
      'updatedAt': FieldValue.serverTimestamp(),
    });

    return doc.id;
  }

  // Get all child profiles.
  Stream<QuerySnapshot<Map<String, dynamic>>> getChildren() {
    return _childrenCollection
        .orderBy('createdAt', descending: false)
        .snapshots();
  }

  // Get one child profile.
  Future<DocumentSnapshot<Map<String, dynamic>>> getChild(
      String childId,
      ) {
    return _childrenCollection.doc(childId).get();
  }

  // Update an existing child profile.
  Future<void> updateChild({
    required String childId,
    required String name,
    required int age,
    String? gender,
  }) async {
    if (name.trim().isEmpty) {
      throw Exception('Child name cannot be empty.');
    }

    if (age < 3 || age > 12) {
      throw Exception('Child age must be between 3 and 12.');
    }

    await _childrenCollection.doc(childId).update({
      'name': name.trim(),
      'age': age,
      'gender': gender,
      'updatedAt': FieldValue.serverTimestamp(),
    });
  }

  // Delete a child profile.
  Future<void> deleteChild(String childId) async {
    await _childrenCollection.doc(childId).delete();
  }
}
