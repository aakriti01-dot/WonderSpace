part of 'activity_library.dart';

const _categoryArtwork = {
  _Library.story: 'story-world',
  _Library.play: 'play-zone',
  _Library.creative: 'creative-corner',
};

const _activityArtwork = {
  'The Lion and the Mouse': 'lion-and-mouse',
  'The Little Seed': 'little-seed',
  'Freeze Dance': 'freeze-dance',
  'Story Charades': 'story-charades',
  'Leaf Rubbings': 'leaf-rubbings',
  'Paper Chain Craft': 'paper-chain',
  'Sock Toss': 'sock-toss',
  'Nature Colour Hunt': 'nature-colour-hunt',
  'Shadow Tag': 'shadow-tag',
};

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
            errorBuilder: (context, error, stackTrace) =>
                Icon(library.icon, color: library.colour, size: 32),
          ),
        ),
      ),
    );
  }
}

class _ActivityCategoryCards extends StatelessWidget {
  const _ActivityCategoryCards({
    required this.selected,
    required this.onChanged,
  });

  final _Library? selected;
  final ValueChanged<_Library?> onChanged;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                'Explore the libraries',
                style: text.titleLarge?.copyWith(color: _ink),
              ),
            ),
            if (selected != null)
              TextButton(
                onPressed: () => onChanged(null),
                child: const Text('All libraries'),
              ),
          ],
        ),
        const SizedBox(height: 8),
        LayoutBuilder(
          builder: (context, constraints) {
            final scale = MediaQuery.textScalerOf(context).scale(14) / 14;
            final columns = constraints.maxWidth >= 340 * scale ? 3 : 2;
            final width = (constraints.maxWidth - (columns - 1) * 8) / columns;

            return Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final library in _Library.values)
                  SizedBox(width: width, child: _category(context, library)),
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _category(BuildContext context, _Library library) {
    final active = library == selected;
    final shape = RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(17),
      side: BorderSide(
        color: active ? library.colour : library.colour.withAlpha(65),
        width: active ? 2 : 1,
      ),
    );

    return Semantics(
      selected: active,
      child: Material(
        color: active
            ? Color.alphaBlend(library.colour.withAlpha(38), _cream)
            : Colors.white,
        shape: shape,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: () {
            if (library == _Library.story) {
              Navigator.of(context).push<void>(
                MaterialPageRoute<void>(
                  builder: (_) => const FirestoreStoryLibraryScreen(),
                ),
              );
              return;
            }
            onChanged(active ? null : library);
          },
          child: Padding(
            padding: const EdgeInsets.all(8),
            child: Column(
              children: [
                SizedBox(
                  height: MediaQuery.textScalerOf(context).scale(34),
                  child: Center(
                    child: Text(
                      library.label,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.labelLarge
                          ?.copyWith(color: _ink, fontWeight: FontWeight.w600),
                    ),
                  ),
                ),
                const SizedBox(height: 5),
                _ActivityPicture(library: library, aspectRatio: 1.22),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ActivityTwoColumnGrid extends StatelessWidget {
  const _ActivityTwoColumnGrid({
    required this.activities,
    required this.onOpen,
  });

  final List<_Activity> activities;
  final ValueChanged<_Activity> onOpen;

  @override
  Widget build(BuildContext context) {
    const gap = 10.0;

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = (constraints.maxWidth - gap) / 2;

        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final activity in activities)
              SizedBox(
                width: width,
                child: _IllustratedActivityCard(
                  activity: activity,
                  onTap: () => onOpen(activity),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _IllustratedActivityCard extends StatelessWidget {
  const _IllustratedActivityCard({required this.activity, required this.onTap});

  final _Activity activity;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final scale = MediaQuery.textScalerOf(context);
    final metadata = text.bodySmall?.copyWith(color: _ink);

    return Card(
      color: Colors.white,
      margin: EdgeInsets.zero,
      clipBehavior: Clip.antiAlias,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SizedBox(
                height: scale.scale(40),
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    activity.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: text.titleSmall?.copyWith(
                      color: _ink,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              _ActivityPicture(
                library: activity.library,
                activityTitle: activity.title,
                aspectRatio: 1.4,
              ),
              const SizedBox(height: 8),
              SizedBox(
                height: scale.scale(34),
                child: Text(
                  '${activity.ageLabel} · ${activity.minutes} min\n'
                  '${activity.setting.label}',
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: metadata,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
