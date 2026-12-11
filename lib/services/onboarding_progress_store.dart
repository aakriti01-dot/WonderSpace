import 'package:cloud_firestore/cloud_firestore.dart';

enum OnboardingOutcome { completed, skipped }

class OnboardingProgressStore {
  const OnboardingProgressStore(this.firestore);

  final FirebaseFirestore firestore;

  DocumentReference<Map<String, dynamic>> _progress(String uid) =>
      firestore.collection('users').doc(uid).collection('onboarding').doc('v1');

  Future<bool> hasFinished(String uid) async {
    final snapshot = await _progress(uid).get(
      const GetOptions(source: Source.server),
    );
    return snapshot.exists;
  }

  Future<void> finish(String uid, OnboardingOutcome outcome) async {
    final reference = _progress(uid);
    await firestore.runTransaction<void>((transaction) async {
      if ((await transaction.get(reference)).exists) return;
      transaction.set(reference, {
        'outcome': outcome.name,
        'finishedAt': FieldValue.serverTimestamp(),
      });
    });
  }
}
