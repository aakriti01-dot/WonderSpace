import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';

class ChildService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // Reference to the currently logged-in parent's children collection.
  CollectionReference<Map<String, dynamic>> get _childrenCollection {
    final user = _auth.currentUser;

    if (user == null) {
      throw Exception('Please log in first.');
    }

    return _firestore.collection('users').doc(user.uid).collection('children');
  }

  // Add a new child profile.

  Future<String> addChild({
    required String name,
    required int age,
    String? gender,
  }) async {
    try {
      final user = _auth.currentUser;

      if (user == null) {
        throw Exception('No logged-in user found. Please log in again.');
      }

      if (name.trim().isEmpty) {
        throw Exception('Child name cannot be empty.');
      }

      if (age < 3 || age > 12) {
        throw Exception('Child age must be between 3 and 12.');
      }

      final doc = await _firestore
          .collection('users')
          .doc(user.uid)
          .collection('children')
          .add({
        'name': name.trim(),
        'age': age,
        'gender': gender,
        'createdAt': FieldValue.serverTimestamp(),
        'updatedAt': FieldValue.serverTimestamp(),
      });

      debugPrint('Child profile created: ${doc.id}');
      return doc.id;
    } catch (e) {
      debugPrint('CHILD PROFILE ERROR: $e');
      rethrow;
    }
  }

  // Get all child profiles safely.
  Stream<QuerySnapshot<Map<String, dynamic>>> getChildren() {
    final user = _auth.currentUser;

    if (user == null) {
      return const Stream.empty();
    }

    return _firestore
        .collection('users')
        .doc(user.uid)
        .collection('children')
        .orderBy('createdAt', descending: false)
        .snapshots();
  }

  // Get one child profile.
  Future<DocumentSnapshot<Map<String, dynamic>>> getChild(
    String childId,
  ) async {
    return await _childrenCollection.doc(childId).get();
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
