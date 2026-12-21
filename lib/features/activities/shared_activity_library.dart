
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

import '../../screens/firestore_story_library_screen.dart';
import 'activity_library.dart';

const _projectId = 'wonderspace-fd722';
const _cream = Color(0xFFFAF7F2);

/// Opens the activity library with the app's authenticated Firebase session.
class SharedActivityLibraryScreen extends StatelessWidget {
  const SharedActivityLibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final auth = FirebaseAuth.instance;

    if (auth.app.options.projectId != _projectId) {
      return const _ActivityAccessMessage(
        text:
        'Activity Library is configured for the WonderSpace Firebase project.',
      );
    }

    return StreamBuilder<User?>(
      stream: auth.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return const _ActivityAccessMessage(
            text: 'Could not check your sign-in.',
          );
        }

        if (snapshot.connectionState == ConnectionState.waiting) {
          return const _ActivityAccessMessage();
        }

        final user = snapshot.data;

        if (user == null) {
          return const _ActivityAccessMessage(
            text: 'Log in to open the Activity Library.',
          );
        }

        return _ActivityRoleGate(
          key: ValueKey(user.uid),
          userId: user.uid,
        );
      },
    );
  }
}

class _ActivityRoleGate extends StatefulWidget {
  const _ActivityRoleGate({
    super.key,
    required this.userId,
  });

  final String userId;

  @override
  State<_ActivityRoleGate> createState() => _ActivityRoleGateState();
}

class _ActivityRoleGateState extends State<_ActivityRoleGate> {
  final _firestore = FirebaseFirestore.instance;

  late Future<bool> _manager;

  @override
  void initState() {
    super.initState();
    _manager = _loadRole();
  }

  Future<bool> _loadRole() async {
    final result = await _firestore
        .collection('activityAdmins')
        .doc(widget.userId)
        .get(const GetOptions(source: Source.server));

    return result.exists;
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<bool>(
      future: _manager,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return _ActivityAccessMessage(
            text:
            'Could not read your activity access. Check the Firestore rules.',
            onRetry: () {
              setState(() {
                _manager = _loadRole();
              });
            },
          );
        }

        if (snapshot.connectionState != ConnectionState.done) {
          return const _ActivityAccessMessage();
        }

        return ActivityLibraryScreen(
          firestore: _firestore,
          showManagement: snapshot.data == true,
          onStoryWorldTap: () {
            Navigator.of(context).push<void>(
              MaterialPageRoute<void>(
                builder: (_) => const FirestoreStoryLibraryScreen(),
              ),
            );
          },
        );
      },
    );
  }
}

class _ActivityAccessMessage extends StatelessWidget {
  const _ActivityAccessMessage({
    this.text,
    this.onRetry,
  });

  final String? text;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _cream,
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: text == null
                ? const CircularProgressIndicator()
                : Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  text!,
                  textAlign: TextAlign.center,
                ),
                if (onRetry != null)
                  TextButton(
                    onPressed: onRetry,
                    child: const Text('Try again'),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
