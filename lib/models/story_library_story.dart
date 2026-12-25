enum StoryLibraryCategory { animals, nature, imagination }

class StoryLibraryStory {
  const StoryLibraryStory({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.illustration,
    required this.readMinutes,
    this.paragraphs,
  });

  final String id;
  final String title;
  final StoryLibraryCategory category;
  final String description;
  final String illustration;
  final int readMinutes;
  final List<String>? paragraphs;
}
