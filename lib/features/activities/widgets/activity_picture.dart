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
    return AspectRatio(
      aspectRatio: aspectRatio,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(13),
        child: ColoredBox(
          color: _cream,
          child: ActivityArtwork(
            title: activityTitle ?? '',
            fallbackIcon: library.icon,
            fallbackColor: library.colour,
            fit: BoxFit.contain,
          ),
        ),
      ),
    );
  }
}
