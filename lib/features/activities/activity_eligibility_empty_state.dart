import 'package:flutter/material.dart';

class ActivityEligibilityEmptyState extends StatelessWidget {
  const ActivityEligibilityEmptyState({
    super.key,
    required this.onReviewFilters,
    this.longerTime,
  });

  final VoidCallback onReviewFilters;
  final ({int minutes, VoidCallback onPressed})? longerTime;

  @override
  Widget build(BuildContext context) {
    const teal = Color(0xFF5D8A85);
    const ink = Color(0xFF274541);
    final text = Theme.of(context).textTheme;
    final suggestion = longerTime;
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 460),
        child: Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(22, 22, 22, 18),
          decoration: BoxDecoration(
            color: const Color(0xFFFBF4E6),
            borderRadius: BorderRadius.circular(24),
            border: Border.all(color: const Color(0xFFE9DCC4)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TweenAnimationBuilder<double>(
                tween: Tween(begin: reduceMotion ? 1.0 : 0.88, end: 1.0),
                duration: reduceMotion
                    ? Duration.zero
                    : const Duration(milliseconds: 360),
                curve: Curves.easeOutCubic,
                builder: (_, scale, child) =>
                    Transform.scale(scale: scale, child: child),
                child: const _EligibilityCompass(),
              ),
              const SizedBox(height: 12),
              Text(
                'No activities match yet',
                textAlign: TextAlign.center,
                style: text.headlineSmall?.copyWith(color: ink),
              ),
              const SizedBox(height: 6),
              Text(
                suggestion == null
                    ? 'Review your filters to find an activity that fits.'
                    : 'A little more time could open up more games.',
                textAlign: TextAlign.center,
                style: text.bodyMedium?.copyWith(
                  color: const Color(0xFF4D625A),
                ),
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: [
                  if (suggestion != null)
                    FilledButton.icon(
                      onPressed: suggestion.onPressed,
                      style: FilledButton.styleFrom(
                        backgroundColor: teal,
                        foregroundColor: const Color(0xFF102B28),
                        minimumSize: const Size(0, 44),
                      ),
                      icon: const Icon(Icons.schedule_rounded, size: 18),
                      label: Text('Try ${suggestion.minutes} minutes'),
                    ),
                  OutlinedButton(
                    onPressed: onReviewFilters,
                    style: OutlinedButton.styleFrom(
                      foregroundColor: ink,
                      minimumSize: const Size(0, 44),
                    ),
                    child: const Text('Review filters'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EligibilityCompass extends StatelessWidget {
  const _EligibilityCompass();

  @override
  Widget build(BuildContext context) {
    return ExcludeSemantics(
      child: SizedBox(
        width: 100,
        height: 70,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Container(
              width: 58,
              height: 58,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFE6EEE4),
              ),
              child: const Icon(
                Icons.explore_outlined,
                size: 32,
                color: Color(0xFF5D8A85),
              ),
            ),
            const Positioned(
              top: 6,
              right: 3,
              child: Icon(
                Icons.auto_awesome_rounded,
                size: 16,
                color: Color(0xFFD9AE54),
              ),
            ),
            const Positioned(
              bottom: 8,
              left: 4,
              child: Icon(
                Icons.eco_outlined,
                size: 17,
                color: Color(0xFFBA6D4D),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
