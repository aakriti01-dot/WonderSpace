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

const _sampleStories = [
  StoryLibraryStory(
    id: 'little-seed',
    title: 'The Little Seed',
    category: StoryLibraryCategory.nature,
    description: 'A tiny seed waits patiently for its first day in the sun.',
    illustration: 'little-seed',
    readMinutes: 2,
  ),
  StoryLibraryStory(
    id: 'lion-and-mouse',
    title: 'The Lion and the Mouse',
    category: StoryLibraryCategory.animals,
    description: 'A small mouse shows a mighty lion how far kindness can go.',
    illustration: 'lion-and-mouse',
    readMinutes: 2,
  ),
  StoryLibraryStory(
    id: 'moonlight-library',
    title: 'The Moonlight Library',
    category: StoryLibraryCategory.imagination,
    description: 'When the lights go out, a bookshelf opens a door to the stars.',
    illustration: 'story-world',
    readMinutes: 2,
  ),
  StoryLibraryStory(
    id: 'forest-colours',
    title: 'Where the Forest Keeps Its Colours',
    category: StoryLibraryCategory.nature,
    description: 'Two curious friends follow a trail of colours through the woods.',
    illustration: 'nature-colour-hunt',
    readMinutes: 2,
  ),
  StoryLibraryStory(
    id: 'fox-finds-a-friend',
    title: 'Fox Finds a Friend',
    category: StoryLibraryCategory.animals,
    description: 'A shy fox follows a trail of leaves and meets someone just as curious.',
    illustration: 'leaf-rubbings',
    readMinutes: 2,
  ),
  StoryLibraryStory(
    id: 'mouse-rain-parade',
    title: 'Mouse’s Rainy-Day Parade',
    category: StoryLibraryCategory.animals,
    description: 'A little mouse turns a wet afternoon into a parade for the whole burrow.',
    illustration: 'lion-and-mouse',
    readMinutes: 2,
  ),
  StoryLibraryStory(
    id: 'rabbit-day-off',
    title: 'Rabbit’s Day Off',
    category: StoryLibraryCategory.animals,
    description: 'Rabbit sets aside the list of chores and discovers an unexpected adventure.',
    illustration: 'story-charades',
    readMinutes: 2,
  ),
  StoryLibraryStory(
    id: 'dewdrop',
    title: 'The Traveling Dewdrop',
    category: StoryLibraryCategory.nature,
    description: 'One small drop takes a surprising journey from a leaf to a cloud.',
    illustration: 'little-seed',
    readMinutes: 2,
  ),
  StoryLibraryStory(
    id: 'wind-collects-leaves',
    title: 'The Wind Collects Leaves',
    category: StoryLibraryCategory.nature,
    description: 'A breeze gathers autumn leaves and delivers a different gift to every door.',
    illustration: 'nature-colour-hunt',
    readMinutes: 2,
  ),
  StoryLibraryStory(
    id: 'paper-moon',
    title: 'A Moon Made of Paper',
    category: StoryLibraryCategory.imagination,
    description: 'A paper chain stretches all the way to the moon on a night made for dreaming.',
    illustration: 'paper-chain',
    readMinutes: 2,
  ),
  StoryLibraryStory(
    id: 'pocket-stars',
    title: 'A Pocket Full of Stars',
    category: StoryLibraryCategory.imagination,
    description: 'A child with a coat full of stars finds a way to light up the whole village.',
    illustration: 'creative-corner',
    readMinutes: 2,
  ),
  StoryLibraryStory(
    id: 'invisible-parade',
    title: 'The Invisible Parade',
    category: StoryLibraryCategory.imagination,
    description: 'Three friends put on a parade with props that only their imaginations can see.',
    illustration: 'story-charades',
    readMinutes: 2,
  ),
];

const _sampleStoryText = <String, List<String>>{
  'little-seed': [
    'A little seed slept under a stone. Every morning it asked the rain, “Is it time?” “First, drink a little,” said the rain. So the seed drank.',
    'One day the seed found a thin stripe of light. It sent a root down and a green shoot up. The stone still stood in its way, so the shoot curled around the edge.',
    'When the first leaf opened, an ant rested in its shade. The seed had wanted to touch the sun. It had never imagined it could share a little shade, too.',
  ],
  'lion-and-mouse': [
    'A mouse ran across a sleeping lion’s paw. The lion woke and cupped her under his toes. “Let me go,” said the mouse. “I might help you one day.” The lion laughed, but lifted his paw.',
    'Later a net fell over the lion. He roared until the birds flew away. The mouse heard him and hurried back. She nibbled one tight rope, then another, until there was a hole big enough for the lion.',
    'The lion lowered his great head to thank her. The mouse climbed onto his paw, and this time he waited until she was ready to hop down.',
  ],
  'moonlight-library': [
    'At closing time, Mina heard a soft knock from a book. She opened it. Inside was a moonlit path, and a tiny fox was waiting beside a shelf of stars.',
    'The fox had borrowed one star to read by and could not remember where it belonged. Mina held it up to the sky. A gap winked at them beside three bright points.',
    'The star slipped home. The fox gave Mina a bookmark shaped like a moon. The next evening she used it to find the path again, and brought a book to read together.',
  ],
  'forest-colours': [
    'Nima and Jo carried three crayons into the woods: red, green, and yellow. They wanted to draw the forest exactly as it was.',
    'They found moss so green it looked wet, and a red mushroom with a speckled cap. Then a cloud passed and the leaves turned silver. Neither child had brought silver.',
    'Jo left that part of the paper blank. Nima added a small cloud. When they looked again, the pale space looked just like the flash of silver they had seen.',
  ],
  'fox-finds-a-friend': [
    'Fen the fox wanted to say hello to someone, but every time he tried, his words folded up like little leaves.',
    'He placed an orange leaf by his den. Across the path, a rabbit placed a yellow one. The next morning they left two more. Soon their leaves made a bridge across the path.',
    'Fen crossed halfway. The rabbit did the same. “Hello,” Fen whispered. “I wondered who was leaving the orange ones,” said the rabbit. They stayed there sorting leaves until the sun went down.',
  ],
  'mouse-rain-parade': [
    'Rain filled the burrow entrance, and Mouse’s friends sat indoors with their noses down. Mouse set an acorn cap beside a drip. Plink, plink, plonk.',
    'A friend tapped a shell in reply. Another shook two dry beans. Soon they had a band. They marched past the pantry, waved at their reflections in a puddle, and bowed to a very surprised snail.',
    'When the rain stopped, the friends asked if the parade was over. Mouse looked at the last drop hanging from a root. It fell with one bright plink. “Now it is,” she said.',
  ],
  'rabbit-day-off': [
    'Rabbit woke with a long list of things to do. Before the first carrot was picked, the wind took the list and flew it across the meadow.',
    'Rabbit followed it past a puddle full of sky and a hill that smelled of mint. At the top, a neighbor was flying a kite. The paper had caught on the kite’s tail.',
    'Rabbit could have taken the list back at once. Instead he held the spool while his neighbor ran. The carrots were still there when he walked home, and there was mint in his pocket.',
  ],
  'dewdrop': [
    'A dewdrop sat on a leaf and held a tiny upside-down picture of the garden. It liked the view, but when the sun warmed the leaf, it lifted into the air.',
    'High above the garden it joined a cloud. Inside were drops that had once been in puddles and rivers. They crowded close as the cloud grew darker.',
    'The dewdrop fell back as rain. It landed on the same leaf and looked for the garden. This time, a small new flower was in the picture.',
  ],
  'wind-collects-leaves': [
    'On the first cool morning of autumn, the wind picked up a red leaf and carried it to a blue door. A child found it and slipped it into a letter.',
    'The wind carried a yellow leaf to an old painter, who mixed a new color to match it. It brought a brown leaf to a snail, who moved underneath just as rain began.',
    'By evening the wind had given away every leaf except one. It tucked the last leaf under the tree where it had started. The tree could keep that one for itself.',
  ],
  'paper-moon': [
    'Zara made a paper chain but ran out of yellow paper for the moon at the end. Her brother brought her a piece of silver wrapping paper and held it up to the window.',
    'They hung their moon over the bed. At night its silver face caught the light from the street, and their chain became a trail across a dark sky.',
    'Zara imagined walking all the way along it. At the moon she found a space just wide enough for two, so she went back to fetch her brother.',
  ],
  'pocket-stars': [
    'Omi found three fallen stars in the grass and put them in her coat. They warmed her fingers the whole way home.',
    'At the first corner she left one at a dark step. At the second she gave one to a neighbor looking for a lost key. She kept the last until she reached her own gate.',
    'Before Omi could take it out, the neighbor came round with a lantern. “Found it,” he said, holding up his key. Now there was enough light for both of them, so they set the last star back in the grass.',
  ],
  'invisible-parade': [
    'Three friends planned a parade, but they had no drum, no flags, and no costumes. So Bea tapped an imaginary drum, Arun waved an invisible flag, and Lio wore a crown that only he could see.',
    'Their first spectator was a child on the doorstep. “What are you carrying?” she asked. “A dragon,” Bea said. The child took the other end of its tail and joined in.',
    'By the time they reached the park, their parade had a whale, a castle, and five more children. It took them all afternoon to put everything away, and the park looked exactly as it had before.',
  ],
};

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
  final _finishedStories = <String>{};

  Future<void> _open(StoryLibraryStory story) async {
    final openStory = widget.onOpenStory;
    final paragraphs = story.paragraphs ?? _sampleStoryText[story.id];
    final canRead = openStory != null || paragraphs != null;

    final read = await showModalBottomSheet<bool>(
      context: context,
      backgroundColor: _cream,
      showDragHandle: true,
      isScrollControlled: true,
      useSafeArea: true,
      constraints: const BoxConstraints(maxWidth: 520),
      builder: (context) => _StoryPreview(story: story, canRead: canRead),
    );

    if (!mounted || read != true) return;
    if (openStory != null) {
      openStory(context, story);
    } else if (paragraphs != null) {
      final alreadyFinished = _finishedStories.contains(story.id);
      await Navigator.of(context).push<void>(
        MaterialPageRoute<void>(
          builder: (_) => _SampleStoryReader(
            story: story,
            paragraphs: paragraphs,
            alreadyFinished: alreadyFinished,
            onFinished: () {
              if (mounted && !_finishedStories.contains(story.id)) {
                setState(() => _finishedStories.add(story.id));
              }
            },
          ),
        ),
      );
    }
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
                if (_finishedStories.isNotEmpty) ...[
                  Align(
                    alignment: AlignmentDirectional.centerStart,
                    child: Semantics(
                      liveRegion: true,
                      child: _ReadingStarBadge(stars: _finishedStories.length),
                    ),
                  ),
                  const SizedBox(height: 8),
                ],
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
                          finished: _finishedStories,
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
  const _StoryTiles({
    super.key,
    required this.stories,
    required this.finished,
    required this.onOpen,
  });

  final List<StoryLibraryStory> stories;
  final Set<String> finished;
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
                    finished: finished.contains(stories[index].id),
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
  const _StoryCard({required this.story, required this.finished, required this.onOpen});

  final StoryLibraryStory story;
  final bool finished;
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
                    finished ? '${category.label} · ★ Read' : category.label,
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
  const _StoryArrival({super.key, required this.delay, required this.child});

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
  const _StoryPreview({required this.story, required this.canRead});

  final StoryLibraryStory story;
  final bool canRead;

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
          if (canRead)
            _StoryLink(
              label: 'Read full story',
              onPressed: () => Navigator.of(context).pop(true),
              primary: true,
            ),
          _StoryLink(
            label: 'Back to library',
            onPressed: () => Navigator.of(context).pop(false),
          ),
        ],
      ),
    );
  }
}

class _StoryLink extends StatelessWidget {
  const _StoryLink({
    required this.label,
    required this.onPressed,
    this.primary = false,
  });

  final String label;
  final VoidCallback onPressed;
  final bool primary;

  @override
  Widget build(BuildContext context) {
    final color = primary ? _ink : _muted;
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: color,
        minimumSize: const Size(48, 48),
        textStyle: GoogleFonts.nunito(
          fontSize: 16,
          fontWeight: primary ? FontWeight.w800 : FontWeight.w700,
          decoration: TextDecoration.underline,
          decorationColor: color,
        ),
      ),
      child: Text(label),
    );
  }
}

class _ReadingStarBadge extends StatelessWidget {
  const _ReadingStarBadge({required this.stars});

  final int stars;

  @override
  Widget build(BuildContext context) {
    return _StoryArrival(
      key: ValueKey(stars),
      delay: 0,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: const Color(0xFFF4E8CD),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 6),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const ExcludeSemantics(
                child: Icon(Icons.star_rounded, size: 19, color: _clay),
              ),
              const SizedBox(width: 5),
              Flexible(
                child: Text(
                  stars == 1 ? '1 reading star' : '$stars reading stars',
                  style: GoogleFonts.nunito(
                    color: _ink,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _SampleStoryReader extends StatefulWidget {
  const _SampleStoryReader({
    required this.story,
    required this.paragraphs,
    required this.alreadyFinished,
    required this.onFinished,
  });

  final StoryLibraryStory story;
  final List<String> paragraphs;
  final bool alreadyFinished;
  final VoidCallback onFinished;

  @override
  State<_SampleStoryReader> createState() => _SampleStoryReaderState();
}

class _SampleStoryReaderState extends State<_SampleStoryReader> {
  final _pages = PageController();
  int _page = 0;
  bool _finished = false;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  void _go(int index) {
    if (!_pages.hasClients) return;
    if (MediaQuery.of(context).disableAnimations) {
      _pages.jumpToPage(index);
    } else {
      _pages.animateToPage(
        index,
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOutCubic,
      );
    }
  }

  void _finish() {
    if (_finished || _page != widget.paragraphs.length - 1) return;
    widget.onFinished();
    setState(() => _finished = true);
  }

  @override
  Widget build(BuildContext context) {
    final total = widget.paragraphs.length;
    return Scaffold(
      backgroundColor: _cream,
      appBar: AppBar(
        foregroundColor: _ink,
        backgroundColor: _cream,
        title: Text('Story World', style: GoogleFonts.fredoka()),
      ),
      body: SafeArea(
        top: false,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 600),
            child: AnimatedSwitcher(
              duration: MediaQuery.of(context).disableAnimations
                  ? Duration.zero
                  : const Duration(milliseconds: 240),
              child: _finished
                  ? _FinishedStory(
                      key: const ValueKey('finished'),
                      alreadyFinished: widget.alreadyFinished,
                    )
                  : Column(
                      key: const ValueKey('reader'),
                      children: [
                        Expanded(
                          child: PageView.builder(
                            controller: _pages,
                            itemCount: total,
                            onPageChanged: (page) => setState(() => _page = page),
                            itemBuilder: (context, index) => ListView(
                              key: PageStorageKey<int>(index),
                              padding: const EdgeInsets.fromLTRB(20, 8, 20, 22),
                              children: [
                                if (index == 0) ...[
                                  ClipRRect(
                                    borderRadius: BorderRadius.circular(24),
                                    child: AspectRatio(
                                      aspectRatio: 2,
                                      child: _Illustration(
                                        name: widget.story.illustration,
                                        icon: widget.story.category.icon,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 18),
                                  Text(
                                    widget.story.title,
                                    style: GoogleFonts.fredoka(
                                      color: _ink,
                                      fontSize: 30,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 16),
                                ],
                                DecoratedBox(
                                  decoration: BoxDecoration(
                                    color: const Color(0xFFFFFCF6),
                                    borderRadius: BorderRadius.circular(22),
                                    border: Border.all(color: _line),
                                  ),
                                  child: Padding(
                                    padding: const EdgeInsets.all(20),
                                    child: Text(
                                      widget.paragraphs[index],
                                      style: GoogleFonts.nunito(
                                        color: _ink,
                                        fontSize: 19,
                                        height: 1.62,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.fromLTRB(20, 4, 20, 10),
                          child: Column(
                            children: [
                              Semantics(
                                liveRegion: true,
                                child: Text(
                                  'Page ${_page + 1} of $total',
                                  style: GoogleFonts.nunito(
                                    color: _muted,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 6),
                              _ReaderDots(current: _page, total: total),
                              Wrap(
                                alignment: WrapAlignment.center,
                                spacing: 12,
                                children: [
                                  if (_page > 0)
                                    _StoryLink(
                                      label: 'Previous page',
                                      onPressed: () => _go(_page - 1),
                                    ),
                                  _StoryLink(
                                    label: _page == total - 1
                                        ? 'Finish story'
                                        : 'Next page',
                                    onPressed: _page == total - 1
                                        ? _finish
                                        : () => _go(_page + 1),
                                    primary: true,
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ReaderDots extends StatelessWidget {
  const _ReaderDots({required this.current, required this.total});

  final int current;
  final int total;

  @override
  Widget build(BuildContext context) {
    final duration = MediaQuery.of(context).disableAnimations
        ? Duration.zero
        : const Duration(milliseconds: 200);
    return ExcludeSemantics(
      child: Wrap(
        alignment: WrapAlignment.center,
        spacing: 7,
        runSpacing: 5,
        children: [
          for (var index = 0; index < total; index++)
            AnimatedContainer(
              duration: duration,
              width: index == current ? 22 : 8,
              height: 8,
              decoration: BoxDecoration(
                color: index <= current ? _teal : _line,
                borderRadius: BorderRadius.circular(8),
              ),
            ),
        ],
      ),
    );
  }
}

class _FinishedStory extends StatelessWidget {
  const _FinishedStory({super.key, required this.alreadyFinished});

  final bool alreadyFinished;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                _Ornament(icon: Icons.auto_awesome_rounded, color: _plum, size: 27, delay: .42),
                SizedBox(width: 12),
                _Ornament(icon: Icons.star_rounded, color: _honey, size: 80, delay: .08),
                SizedBox(width: 12),
                _Ornament(icon: Icons.auto_awesome_rounded, color: _clay, size: 27, delay: .52),
              ],
            ),
            const SizedBox(height: 12),
            Text(
              'Story finished!',
              textAlign: TextAlign.center,
              style: GoogleFonts.fredoka(
                color: _ink,
                fontSize: 32,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              alreadyFinished
                  ? 'This story already has a reading star.'
                  : 'You earned a reading star.',
              textAlign: TextAlign.center,
              style: GoogleFonts.nunito(color: _muted, fontSize: 16),
            ),
            const SizedBox(height: 10),
            _StoryLink(
              label: 'Back to library',
              onPressed: () => Navigator.of(context).pop(),
              primary: true,
            ),
          ],
        ),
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
