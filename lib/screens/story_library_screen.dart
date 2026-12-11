import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

const _cream = Color(0xFFFAF7F2);
const _ink = Color(0xFF354B46);
const _muted = Color(0xFF586762);
const _teal = Color(0xFF5D8A85);
const _line = Color(0xFFE5DDD0);
const _honey = Color(0xFFD9AE54);
const _clay = Color(0xFFBA6D4D);
const _plum = Color(0xFF7D6792);

enum StoryLibraryCategory {
  animals('Animals', Icons.pets_outlined, Color(0xFFF4E8CD)),
  nature('Nature', Icons.eco_outlined, Color(0xFFE4EDDF)),
  imagination('Imagination', Icons.auto_awesome_outlined, Color(0xFFEEE7F4));

  const StoryLibraryCategory(this.label, this.icon, this.tint);
  final String label;
  final IconData icon;
  final Color tint;
}

@immutable
class StoryLibraryStory {
  const StoryLibraryStory({
    required this.id,
    required this.title,
    required this.category,
    required this.description,
    required this.illustration,
    required this.readMinutes,
  });

  final String id;
  final String title;
  final StoryLibraryCategory category;
  final String description;
  final String illustration;
  final int readMinutes;
}

const _sampleStories = [
  StoryLibraryStory(
    id: 'little-seed',
    title: 'The Little Seed',
    category: StoryLibraryCategory.nature,
    description: 'A tiny seed waits patiently for its first day in the sun.',
    illustration: 'little-seed',
    readMinutes: 10,
  ),
  StoryLibraryStory(
    id: 'lion-and-mouse',
    title: 'The Lion and the Mouse',
    category: StoryLibraryCategory.animals,
    description: 'A small mouse shows a mighty lion how far kindness can go.',
    illustration: 'lion-and-mouse',
    readMinutes: 10,
  ),
  StoryLibraryStory(
    id: 'moonlight-library',
    title: 'The Moonlight Library',
    category: StoryLibraryCategory.imagination,
    description: 'When the lights go out, a bookshelf opens a door to the stars.',
    illustration: 'story-world',
    readMinutes: 7,
  ),
  StoryLibraryStory(
    id: 'forest-colours',
    title: 'Where the Forest Keeps Its Colours',
    category: StoryLibraryCategory.nature,
    description: 'Two curious friends follow a trail of colours through the woods.',
    illustration: 'nature-colour-hunt',
    readMinutes: 8,
  ),
  StoryLibraryStory(
    id: 'fox-finds-a-friend',
    title: 'Fox Finds a Friend',
    category: StoryLibraryCategory.animals,
    description: 'A shy fox follows a trail of leaves and meets someone just as curious.',
    illustration: 'leaf-rubbings',
    readMinutes: 6,
  ),
  StoryLibraryStory(
    id: 'mouse-rain-parade',
    title: 'Mouse’s Rainy-Day Parade',
    category: StoryLibraryCategory.animals,
    description: 'A little mouse turns a wet afternoon into a parade for the whole burrow.',
    illustration: 'lion-and-mouse',
    readMinutes: 5,
  ),
  StoryLibraryStory(
    id: 'rabbit-day-off',
    title: 'Rabbit’s Day Off',
    category: StoryLibraryCategory.animals,
    description: 'Rabbit sets aside the list of chores and discovers an unexpected adventure.',
    illustration: 'story-charades',
    readMinutes: 7,
  ),
  StoryLibraryStory(
    id: 'dewdrop',
    title: 'The Traveling Dewdrop',
    category: StoryLibraryCategory.nature,
    description: 'One small drop takes a surprising journey from a leaf to a cloud.',
    illustration: 'little-seed',
    readMinutes: 6,
  ),
  StoryLibraryStory(
    id: 'wind-collects-leaves',
    title: 'The Wind Collects Leaves',
    category: StoryLibraryCategory.nature,
    description: 'A breeze gathers autumn leaves and delivers a different gift to every door.',
    illustration: 'nature-colour-hunt',
    readMinutes: 8,
  ),
  StoryLibraryStory(
    id: 'paper-moon',
    title: 'A Moon Made of Paper',
    category: StoryLibraryCategory.imagination,
    description: 'A paper chain stretches all the way to the moon on a night made for dreaming.',
    illustration: 'paper-chain',
    readMinutes: 8,
  ),
  StoryLibraryStory(
    id: 'pocket-stars',
    title: 'A Pocket Full of Stars',
    category: StoryLibraryCategory.imagination,
    description: 'A child with a coat full of stars finds a way to light up the whole village.',
    illustration: 'creative-corner',
    readMinutes: 9,
  ),
  StoryLibraryStory(
    id: 'invisible-parade',
    title: 'The Invisible Parade',
    category: StoryLibraryCategory.imagination,
    description: 'Three friends put on a parade with props that only their imaginations can see.',
    illustration: 'story-charades',
    readMinutes: 7,
  ),
];

class StoryLibraryScreen extends StatefulWidget {
  const StoryLibraryScreen({
    super.key,
    this.stories = _sampleStories,
    this.onOpenStory,
  });

  final List<StoryLibraryStory> stories;
  final void Function(BuildContext context, StoryLibraryStory story)? onOpenStory;

  @override
  State<StoryLibraryScreen> createState() => _StoryLibraryScreenState();
}

class _StoryLibraryScreenState extends State<StoryLibraryScreen> {
  StoryLibraryCategory? _selected;

  void _open(StoryLibraryStory story) {
    final openStory = widget.onOpenStory;
    if (openStory != null) {
      openStory(context, story);
      return;
    }
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: _cream,
      showDragHandle: true,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: const BoxConstraints(maxWidth: 520),
      builder: (context) => _StoryPreview(story: story),
    );
  }

  @override
  Widget build(BuildContext context) {
    final selected = _selected;
    final stories = selected == null
        ? widget.stories
        : widget.stories.where((story) => story.category == selected).toList();
    final reduceMotion = MediaQuery.of(context).disableAnimations;

    return Scaffold(
      backgroundColor: _cream,
      appBar: AppBar(
        backgroundColor: _cream,
        foregroundColor: _ink,
        surfaceTintColor: Colors.transparent,
        centerTitle: true,
        title: Text(
          'Story World',
          style: GoogleFonts.fredoka(color: _ink, fontWeight: FontWeight.w600),
        ),
      ),
      body: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 760),
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
              children: [
                const _StoryHero(),
                const SizedBox(height: 24),
                Row(
                  children: [
                    const ExcludeSemantics(
                      child: Icon(Icons.auto_awesome_rounded, size: 19, color: _clay),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Browse by category',
                        style: GoogleFonts.fredoka(
                          fontSize: 24,
                          color: _ink,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    _CategoryChip(
                      label: 'All stories',
                      icon: Icons.menu_book_outlined,
                      tint: const Color(0xFFDCEAE4),
                      selected: selected == null,
                      onSelect: () => setState(() => _selected = null),
                    ),
                    for (final category in StoryLibraryCategory.values)
                      _CategoryChip(
                        label: category.label,
                        icon: category.icon,
                        tint: category.tint,
                        selected: selected == category,
                        onSelect: () => setState(() => _selected = category),
                      ),
                  ],
                ),
                const SizedBox(height: 20),
                Semantics(
                  liveRegion: true,
                  child: Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const ExcludeSemantics(
                          child: Icon(Icons.bookmark_outline_rounded, size: 17, color: _teal),
                        ),
                        const SizedBox(width: 5),
                        Flexible(
                          child: Text(
                            stories.length == 1 ? '1 story' : '${stories.length} stories',
                            style: GoogleFonts.nunito(
                              color: _muted,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                AnimatedSwitcher(
                  duration: reduceMotion
                      ? Duration.zero
                      : const Duration(milliseconds: 180),
                  layoutBuilder: (currentChild, previousChildren) => Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      for (final previous in previousChildren)
                        IgnorePointer(child: ExcludeSemantics(child: previous)),
                      if (currentChild != null) currentChild,
                    ],
                  ),
                  child: stories.isEmpty
                      ? _EmptyStories(
                          key: ValueKey(selected),
                          onClear: selected == null
                              ? null
                              : () => setState(() => _selected = null),
                        )
                      : _StoryTiles(
                          key: ValueKey(selected),
                          stories: stories,
                          onOpen: _open,
                        ),
                ),
                const SizedBox(height: 25),
                const Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _Ornament(icon: Icons.eco_outlined, color: _teal, size: 19, delay: .18),
                    SizedBox(width: 13),
                    _Ornament(icon: Icons.nightlight_round, color: _plum, size: 18, delay: .28),
                    SizedBox(width: 13),
                    _Ornament(icon: Icons.auto_awesome_rounded, color: _clay, size: 18, delay: .38),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _StoryHero extends StatelessWidget {
  const _StoryHero();

  @override
  Widget build(BuildContext context) {
    return Container(
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFFF8EBD5), Color(0xFFF8F2E9), Color(0xFFE7EEE0)],
        ),
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: _line),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final copy = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Row(
                children: [
                  _Ornament(icon: Icons.auto_awesome_rounded, color: _clay, size: 19, delay: .05),
                  SizedBox(width: 7),
                  _Ornament(icon: Icons.star_rounded, color: _honey, size: 13, delay: .25),
                  SizedBox(width: 7),
                  _Ornament(icon: Icons.eco_outlined, color: _teal, size: 17, delay: .42),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                'A little wonder on every page',
                style: GoogleFonts.fredoka(
                  color: _ink,
                  fontSize: 30,
                  height: 1.08,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 9),
              Text(
                'Pick a story to read together.',
                style: GoogleFonts.nunito(color: _muted, fontSize: 15),
              ),
            ],
          );
          final narrow = constraints.maxWidth < 330 ||
              MediaQuery.textScalerOf(context).scale(16) > 22;
          const artwork = _StoryArrival(
            delay: .10,
            child: AspectRatio(
              aspectRatio: 1.25,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Padding(
                    padding: EdgeInsets.fromLTRB(6, 6, 8, 8),
                    child: ClipRRect(
                      borderRadius: BorderRadius.all(Radius.circular(22)),
                      child: _Illustration(
                        name: 'story-world',
                        icon: Icons.menu_book_rounded,
                      ),
                    ),
                  ),
                  Positioned(
                    right: 1,
                    top: 1,
                    child: _Ornament(
                      icon: Icons.star_rounded, color: _honey, size: 22, delay: .34,
                    ),
                  ),
                  Positioned(
                    left: 0,
                    bottom: 1,
                    child: _Ornament(
                      icon: Icons.auto_awesome_rounded, color: _clay, size: 18, delay: .47,
                    ),
                  ),
                ],
              ),
            ),
          );
          return Padding(
            padding: const EdgeInsets.all(16),
            child: narrow
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [artwork, const SizedBox(height: 14), copy],
                  )
                : Row(
                    children: [
                      Expanded(flex: 11, child: copy),
                      const SizedBox(width: 12),
                      Expanded(flex: 9, child: artwork),
                    ],
                  ),
          );
        },
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    required this.label,
    required this.icon,
    required this.tint,
    required this.selected,
    required this.onSelect,
  });

  final String label;
  final IconData icon;
  final Color tint;
  final bool selected;
  final VoidCallback onSelect;

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      avatar: Icon(icon, size: 17, color: _ink),
      showCheckmark: false,
      selected: selected,
      selectedColor: tint,
      backgroundColor: const Color(0xFFFFFCF6),
      side: BorderSide(color: selected ? _teal : _line, width: selected ? 1.5 : 1),
      labelStyle: GoogleFonts.nunito(
        color: _ink,
        fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
      ),
      onSelected: (_) => onSelect(),
    );
  }
}

class _StoryTiles extends StatelessWidget {
  const _StoryTiles({super.key, required this.stories, required this.onOpen});

  final List<StoryLibraryStory> stories;
  final ValueChanged<StoryLibraryStory> onOpen;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final available = constraints.maxWidth;
        final largeText = MediaQuery.textScalerOf(context).scale(16) > 22;
        final columns = largeText || available < 302 ? 1 : (available > 630 ? 3 : 2);
        const gap = 12.0;
        final width = (available - gap * (columns - 1)) / columns;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (var index = 0; index < stories.length; index++)
              SizedBox(
                width: width,
                child: _StoryArrival(
                  delay: index.clamp(0, 5).toDouble() * .055,
                  child: _StoryCard(
                    story: stories[index],
                    onOpen: () => onOpen(stories[index]),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _StoryCard extends StatelessWidget {
  const _StoryCard({required this.story, required this.onOpen});

  final StoryLibraryStory story;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    final category = story.category;
    return Material(
      color: const Color(0xFFFFFCF6),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(21),
        side: const BorderSide(color: _line),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onOpen,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AspectRatio(
              aspectRatio: 1.42,
              child: ColoredBox(
                color: category.tint,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    _Illustration(name: story.illustration, icon: category.icon),
                    PositionedDirectional(
                      top: 8,
                      end: 8,
                      child: ExcludeSemantics(
                        child: DecoratedBox(
                          decoration: BoxDecoration(
                            color: category.tint,
                            shape: BoxShape.circle,
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(6),
                            child: Icon(category.icon, color: _ink, size: 16),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 11, 12, 12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    category.label,
                    style: GoogleFonts.nunito(
                      color: _muted,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    story.title,
                    style: GoogleFonts.fredoka(
                      color: _ink,
                      fontSize: 18,
                      height: 1.15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Wrap(
                    spacing: 5,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      const Icon(Icons.schedule_rounded, size: 15, color: _muted),
                      Text('${story.readMinutes} min', style: GoogleFonts.nunito(color: _muted)),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Illustration extends StatelessWidget {
  const _Illustration({required this.name, required this.icon});

  final String name;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      'assets/activity_cards/$name.webp',
      fit: BoxFit.cover,
      excludeFromSemantics: true,
      errorBuilder: (_, error, stackTrace) => Center(
        child: Icon(icon, color: _teal, size: 44),
      ),
    );
  }
}

class _StoryArrival extends StatelessWidget {
  const _StoryArrival({required this.delay, required this.child});

  final double delay;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.of(context).disableAnimations) return child;
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: const Duration(milliseconds: 620),
      child: child,
      builder: (context, time, child) {
        final progress = ((time - delay) / (1 - delay)).clamp(0.0, 1.0).toDouble();
        final eased = Curves.easeOutCubic.transform(progress);
        return Opacity(
          opacity: eased,
          child: Transform.translate(offset: Offset(0, (1 - eased) * 12), child: child),
        );
      },
    );
  }
}

class _Ornament extends StatelessWidget {
  const _Ornament({
    required this.icon,
    required this.color,
    required this.size,
    required this.delay,
  });

  final IconData icon;
  final Color color;
  final double size;
  final double delay;

  @override
  Widget build(BuildContext context) {
    final artwork = Icon(icon, size: size, color: color);
    return ExcludeSemantics(
      child: MediaQuery.of(context).disableAnimations
          ? artwork
          : TweenAnimationBuilder<double>(
              tween: Tween<double>(begin: 0, end: 1),
              duration: const Duration(milliseconds: 780),
              child: artwork,
              builder: (context, time, child) {
                final progress = ((time - delay) / (1 - delay)).clamp(0.0, 1.0).toDouble();
                final fade = Curves.easeOutCubic.transform(progress);
                final scale = Curves.easeOutBack.transform(progress);
                return Opacity(
                  opacity: fade,
                  child: Transform.rotate(
                    angle: (1 - fade) * -.26,
                    child: Transform.scale(scale: .55 + scale * .45, child: child),
                  ),
                );
              },
            ),
    );
  }
}

class _StoryPreview extends StatelessWidget {
  const _StoryPreview({required this.story});

  final StoryLibraryStory story;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(18),
            child: AspectRatio(
              aspectRatio: 2.1,
              child: _Illustration(name: story.illustration, icon: story.category.icon),
            ),
          ),
          const SizedBox(height: 15),
          Text(
            story.title,
            style: GoogleFonts.fredoka(color: _ink, fontSize: 26, fontWeight: FontWeight.w600),
          ),
          const SizedBox(height: 6),
          Text(story.description, style: GoogleFonts.nunito(color: _muted, fontSize: 16)),
          const SizedBox(height: 14),
          Align(
            alignment: Alignment.centerRight,
            child: TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Back to library'),
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyStories extends StatelessWidget {
  const _EmptyStories({super.key, this.onClear});

  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 22),
      child: Column(
        children: [
          const Icon(Icons.auto_stories_outlined, color: _teal, size: 38),
          const SizedBox(height: 8),
          Text(
            onClear == null ? 'No stories are available yet.' : 'No stories in this category yet.',
            textAlign: TextAlign.center,
            style: GoogleFonts.nunito(color: _muted, fontWeight: FontWeight.w700),
          ),
          if (onClear != null)
            TextButton(onPressed: onClear, child: const Text('Show all stories')),
        ],
      ),
    );
  }
}
