import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../services/story_catalogue.dart';
import 'story_library_screen.dart';

class FirestoreStoryLibraryScreen extends StatefulWidget {
  const FirestoreStoryLibraryScreen({
    super.key,
    this.catalogue,
    this.onOpenStory,
  });

  final FirestoreStoryCatalogue? catalogue;
  final void Function(BuildContext context, StoryLibraryStory story)? onOpenStory;

  @override
  State<FirestoreStoryLibraryScreen> createState() =>
      _FirestoreStoryLibraryScreenState();
}

class _FirestoreStoryLibraryScreenState extends State<FirestoreStoryLibraryScreen> {
  late Stream<List<StoryLibraryStory>> _stories = _load();

  Stream<List<StoryLibraryStory>> _load() =>
      (widget.catalogue ?? FirestoreStoryCatalogue(FirebaseFirestore.instance))
          .watchPublished();

  @override
  void didUpdateWidget(covariant FirestoreStoryLibraryScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.catalogue != widget.catalogue) _stories = _load();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<List<StoryLibraryStory>>(
      stream: _stories,
      builder: (context, snapshot) {
        if (!snapshot.hasError && snapshot.hasData) {
          return StoryLibraryScreen(
            stories: snapshot.data!,
            onOpenStory: widget.onOpenStory,
          );
        }
        const ink = Color(0xFF354B46);
        const cream = Color(0xFFFAF7F2);
        return Scaffold(
          backgroundColor: cream,
          appBar: AppBar(
            backgroundColor: cream,
            foregroundColor: ink,
            title: Text('Story World', style: GoogleFonts.fredoka()),
          ),
          body: Center(
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: snapshot.hasError
                  ? Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(Icons.menu_book_outlined, color: ink, size: 40),
                        const SizedBox(height: 10),
                        const Text('Could not load stories. Please try again.'),
                        TextButton(
                          onPressed: () => setState(() => _stories = _load()),
                          child: const Text('Try again'),
                        ),
                      ],
                    )
                  : const CircularProgressIndicator(
                      semanticsLabel: 'Loading stories',
                    ),
            ),
          ),
        );
      },
    );
  }
}
