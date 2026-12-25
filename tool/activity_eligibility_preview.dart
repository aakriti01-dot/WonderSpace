import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:wonderspace/services/firebase_startup.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:wonderspace/features/activities/activity_finder_screen.dart';
import 'package:wonderspace/firebase_options.dart';

late final FirebaseApp _finderApp;

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  _finderApp = await initializeWonderSpaceFirebase(
    DefaultFirebaseOptions.currentPlatform,
    androidFallbackName: 'WonderSpaceSprint6',
  );

  final base = GoogleFonts.nunitoTextTheme();
  final heading = GoogleFonts.fredoka(
    color: const Color(0xFF274541),
    fontWeight: FontWeight.w500,
  );
  runApp(
    MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFFAF7F2),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF5D8A85)),
        textTheme: base.copyWith(
          titleLarge: heading,
          titleMedium: heading.copyWith(fontSize: 16),
        ),
      ),
      home: const _FinderSession(),
    ),
  );
}

class _FinderSession extends StatefulWidget {
  const _FinderSession();

  @override
  State<_FinderSession> createState() => _FinderSessionState();
}

class _FinderSessionState extends State<_FinderSession> {
  late final _auth = FirebaseAuth.instanceFor(app: _finderApp).authStateChanges();

  @override
  Widget build(BuildContext context) => StreamBuilder<User?>(
    stream: _auth,
    builder: (context, snapshot) {
      if (snapshot.hasError) {
        return const Scaffold(
          body: Center(child: Text('Could not check your sign-in.')),
        );
      }
      if (snapshot.connectionState == ConnectionState.waiting) {
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      }
      final user = snapshot.data;
      return user == null
          ? const _FinderLogin()
          : _PublishedFinder(key: ValueKey(user.uid));
    },
  );
}

class _PublishedFinder extends StatefulWidget {
  const _PublishedFinder({super.key});

  @override
  State<_PublishedFinder> createState() => _PublishedFinderState();
}

class _PublishedFinderState extends State<_PublishedFinder> {
  late var _feed = _load();

  Stream<QuerySnapshot<Map<String, dynamic>>> _load() => FirebaseFirestore.instanceFor(app: _finderApp)
      .collection('activities')
      .where('isPublished', isEqualTo: true)
      .snapshots();

  @override
  Widget build(
    BuildContext context,
  ) => StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
    stream: _feed,
    builder: (context, snapshot) {
      if (snapshot.hasError) {
        debugPrint('Finder Firestore query: ${snapshot.error}');
        return Scaffold(
          body: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Could not load published activities.'),
                TextButton(
                  onPressed: () => setState(() => _feed = _load()),
                  child: const Text('Try again'),
                ),
              ],
            ),
          ),
        );
      }
      if (!snapshot.hasData) {
        return const Scaffold(body: Center(child: CircularProgressIndicator()));
      }
      final rows = [
        for (final doc in snapshot.data!.docs)
          <String, Object?>{...doc.data(), 'id': doc.id},
      ];
      final legacy = rows
          .where((row) => !row.containsKey('essentialMaterials'))
          .length;
      final invalidPlayers = rows.where((row) {
        final min = row['minPlayers'];
        final max = row['maxPlayers'];
        return min is! int || max is! int || min < 1 || max < min;
      }).length;
      debugPrint(
        'Finder database: ${rows.length} published, $legacy legacy materials, '
        '$invalidPlayers missing or invalid player ranges, cache=${snapshot.data!.metadata.isFromCache}.',
      );

      return ActivityFinderScreen(
        activities: rows,
        onSignOut: FirebaseAuth.instanceFor(app: _finderApp).signOut,
      );
    },
  );
}

class _FinderLogin extends StatefulWidget {
  const _FinderLogin();

  @override
  State<_FinderLogin> createState() => _FinderLoginState();
}

class _FinderLoginState extends State<_FinderLogin> {
  final _email = TextEditingController();
  final _password = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _signIn() async {
    if (_email.text.trim().isEmpty || _password.text.isEmpty) {
      setState(() => _error = 'Enter your WonderSpace email and password.');
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await FirebaseAuth.instanceFor(app: _finderApp).signInWithEmailAndPassword(
        email: _email.text.trim(),
        password: _password.text,
      );
    } on FirebaseAuthException catch (error) {
      if (mounted) setState(() => _error = 'Sign-in failed (${error.code}).');
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('Activity Finder')),
    body: SafeArea(
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 400),
          child: ListView(
            shrinkWrap: true,
            padding: const EdgeInsets.all(20),
            children: [
              const Text('Sign in with your WonderSpace test account.'),
              TextField(
                controller: _email,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(labelText: 'Email'),
              ),
              TextField(
                controller: _password,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Password'),
              ),
              if (_error != null)
                Padding(
                  padding: const EdgeInsets.only(top: 8),
                  child: Text(_error!),
                ),
              const SizedBox(height: 14),
              FilledButton(
                onPressed: _busy ? null : _signIn,
                child: Text(_busy ? 'Signing in…' : 'Sign in'),
              ),
            ],
          ),
        ),
      ),
    ),
  );
}
