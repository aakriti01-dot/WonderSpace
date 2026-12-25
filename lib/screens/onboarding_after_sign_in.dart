import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../features/activities/shared_activity_library.dart';
import '../services/onboarding_progress_store.dart';
import '../services/user_service.dart';
import 'wonderspace_onboarding_screen.dart';


void openWonderSpaceAfterSignIn(BuildContext context, String userId) {
  Navigator.of(context).pushAndRemoveUntil<void>(
    MaterialPageRoute<void>(
      builder: (_) => _OnboardingGate(userId: userId),
    ),
    (_) => false,
  );
}

class _OnboardingGate extends StatefulWidget {
  const _OnboardingGate({required this.userId});

  final String userId;

  @override
  State<_OnboardingGate> createState() => _OnboardingGateState();
}

class _OnboardingGateState extends State<_OnboardingGate> {
  late final _store = OnboardingProgressStore(FirebaseFirestore.instance);
  late final _profiles = UserService();
  late Future<bool> _seen = _loadProgress();
  bool _finished = false;

  Future<bool> _loadProgress() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null || user.uid != widget.userId) {
      throw StateError('Your sign-in has changed. Log in again.');
    }
    await _profiles.ensureUserProfile(user);
    return _store.hasFinished(user.uid);
  }

  Future<void> _finish(OnboardingOutcome outcome) async {
    if (FirebaseAuth.instance.currentUser?.uid != widget.userId) {
      throw StateError('Your sign-in has changed. Log in again.');
    }
    await _store.finish(widget.userId, outcome);
    if (mounted) setState(() => _finished = true);
  }

  Widget _destination() {
    return const SharedActivityLibraryScreen();
  }

  @override
  Widget build(BuildContext context) {
    if (_finished) return _destination();
    return FutureBuilder<bool>(
      future: _seen,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return const Scaffold(
            body: Center(child: CircularProgressIndicator()),
          );
        }
        if (snapshot.hasError) {
          return Scaffold(
            body: Center(
              child: TextButton(
                onPressed: () => setState(
                  () => _seen = _loadProgress(),
                ),
                child: const Text('Could not load your tour status. Retry'),
              ),
            ),
          );
        }
        return snapshot.data == true
            ? _destination()
            : WonderSpaceOnboardingScreen(
                onFinish: () => _finish(OnboardingOutcome.completed),
                onSkip: () => _finish(OnboardingOutcome.skipped),
              );
      },
    );
  }
}
