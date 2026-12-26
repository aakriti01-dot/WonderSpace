import 'package:firebase_auth/firebase_auth.dart';

class AuthService {
  final FirebaseAuth _auth = FirebaseAuth.instance;

  User? get currentUser => _auth.currentUser;

  String? get currentUserId => _auth.currentUser?.uid;
  Future<String?> resetPassword(String email) async {
    try {
      await _auth.sendPasswordResetEmail(email: email.trim());
      return null;
    } on FirebaseAuthException catch (error) {
      return switch (error.code) {
        'invalid-email' => 'Please enter a valid email address.',
        'too-many-requests' => 'Too many requests. Please try again later.',
        'network-request-failed' =>
        'Please check your internet connection.',
        _ => 'Unable to send reset email. Please try again.',
      };
    } catch (_) {
      return 'Something went wrong. Please try again.';
    }
  }
  Future<UserCredential> signInWithEmailAndPassword({
    required String email,
    required String password,
  }) async {
    return await _auth.signInWithEmailAndPassword(
      email: email.trim(),
      password: password,
    );
  }

  Future<void> signOut() async {
    await _auth.signOut();
  }

  Future<bool> isLoggedIn() async {
    return _auth.currentUser != null;
  }

  Stream<User?> get authStateChanges {
    return _auth.authStateChanges();
  }
}
