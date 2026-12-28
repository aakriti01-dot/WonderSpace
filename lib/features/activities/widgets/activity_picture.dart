part of '../activity_library.dart';

class _ActivityPicture extends StatelessWidget {
  const _ActivityPicture({
    required this.library,
    this.activityTitle,
    this.aspectRatio = 1.6,
  });

  final _Library library;
  final String? activityTitle;
  final double aspectRatio;

  @override
  Widget build(BuildContext context) {
    final name = _activityArtwork[activityTitle] ?? _categoryArtwork[library]!;

    return AspectRatio(
      aspectRatio: aspectRatio,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(13),
        child: ColoredBox(
          color: _cream,
          child: Image.asset(
            'assets/activity_cards/$name.webp',
            fit: BoxFit.contain,
            excludeFromSemantics: true,
            errorBuilder: (context, error, stackTrace) {
              return Icon(library.icon, color: library.colour, size: 32);
            },
          ),
        ),
      ),
    );
  }
}
