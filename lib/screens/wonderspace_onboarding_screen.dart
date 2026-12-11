import 'package:flutter/material.dart';

class WonderSpaceOnboardingScreen extends StatefulWidget {
  const WonderSpaceOnboardingScreen({super.key, required this.onFinish, this.onSkip});

  final Future<void> Function() onFinish;
  final Future<void> Function()? onSkip;

  @override
  State<WonderSpaceOnboardingScreen> createState() =>
      _WonderSpaceOnboardingScreenState();
}

class _WonderSpaceOnboardingScreenState
    extends State<WonderSpaceOnboardingScreen> {
  static const _ink = Color(0xFF354B46);
  static const _cream = Color(0xFFFAF7F2);
  static const _steps = [
    (
      title: 'Welcome to WonderSpace',
      body: 'Find simple, screen-free things to do together. Start with an idea that suits your family.',
      assets: ['creative-corner', 'play-zone', 'story-world'],
      icon: Icons.auto_awesome_rounded,
      tint: Color(0xFFF7EACD),
    ),
    (
      title: 'Find your next activity',
      body: 'Explore Play Zone and Creative Corner. Check the age range, time and materials before you begin.',
      assets: ['freeze-dance', 'nature-colour-hunt', 'paper-chain'],
      icon: Icons.palette_outlined,
      tint: Color(0xFFF4E6DC),
    ),
    (
      title: 'Open a world of stories',
      body: 'Browse Story World, pick a story for your child’s age and make time to read together.',
      assets: ['lion-and-mouse', 'little-seed', 'story-charades'],
      icon: Icons.auto_stories_outlined,
      tint: Color(0xFFEBE6F2),
    ),
  ];

  final _pages = PageController();
  int _index = 0;
  bool _finishing = false;
  bool _moving = false;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  Future<void> _moveTo(int page) async {
    if (_moving || _finishing || !_pages.hasClients) return;
    if (MediaQuery.of(context).disableAnimations) {
      _pages.jumpToPage(page);
      return;
    }
    setState(() => _moving = true);
    try {
      await _pages.animateToPage(
        page,
        duration: const Duration(milliseconds: 260),
        curve: Curves.easeOutCubic,
      );
    } finally {
      if (mounted) setState(() => _moving = false);
    }
  }

  Future<void> _finish({bool skipped = false}) async {
    if (_finishing) return;
    setState(() => _finishing = true);
    try {
      await (skipped ? (widget.onSkip ?? widget.onFinish) : widget.onFinish)();
    } catch (_) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Could not finish the tour. Try again.')),
      );
    } finally {
      if (mounted) setState(() => _finishing = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isLast = _index == _steps.length - 1;
    final text = Theme.of(context).textTheme;
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      backgroundColor: _cream,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 20, 16),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('WonderSpace', style: text.titleLarge?.copyWith(
                        color: _ink,
                        fontWeight: FontWeight.w700,
                      )),
                      TextButton(
                        onPressed: _finishing ? null : () => _finish(skipped: true),
                        child: const Text('Skip'),
                      ),
                    ],
                  ),
                  Expanded(
                    child: PageView.builder(
                      controller: _pages,
                      itemCount: _steps.length,
                      onPageChanged: (page) => setState(() => _index = page),
                      itemBuilder: (context, index) {
                        final step = _steps[index];
                        return SingleChildScrollView(
                          padding: const EdgeInsets.fromLTRB(0, 14, 0, 16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              _OnboardingArt(
                                assets: step.assets,
                                icon: step.icon,
                                tint: step.tint,
                                active: index == _index,
                              ),
                              const SizedBox(height: 22),
                              Text(
                                step.title,
                                textAlign: TextAlign.center,
                                style: text.headlineSmall?.copyWith(
                                  color: _ink,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Text(
                                step.body,
                                textAlign: TextAlign.center,
                                style: text.bodyLarge?.copyWith(
                                  color: _ink,
                                  height: 1.45,
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                  Semantics(
                    liveRegion: true,
                    label: 'Step ${_index + 1} of ${_steps.length}',
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(_steps.length, (index) {
                        return ExcludeSemantics(
                          child: AnimatedContainer(
                            duration: MediaQuery.of(context).disableAnimations
                                ? Duration.zero
                                : const Duration(milliseconds: 240),
                            curve: Curves.easeOut,
                            margin: const EdgeInsets.symmetric(horizontal: 4),
                            width: index == _index ? 24 : 8,
                            height: 8,
                            decoration: BoxDecoration(
                              color: index == _index ? _ink : colors.outlineVariant,
                              borderRadius: BorderRadius.circular(8),
                            ),
                          ),
                        );
                      }),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      if (_index > 0) ...[
                        TextButton(
                          onPressed: _finishing || _moving
                              ? null
                              : () => _moveTo(_index - 1),
                          child: const Text('Back'),
                        ),
                        const SizedBox(width: 8),
                      ],
                      Expanded(
                        child: FilledButton(
                          style: FilledButton.styleFrom(
                            backgroundColor: _ink,
                            foregroundColor: Colors.white,
                            minimumSize: const Size.fromHeight(52),
                          ),
                          onPressed: _finishing || _moving
                              ? null
                              : isLast
                                  ? _finish
                                  : () => _moveTo(_index + 1),
                          child: Text(isLast ? 'Go to dashboard' : 'Next'),
                        ),
                      ),
                    ],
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

class _OnboardingArt extends StatelessWidget {
  const _OnboardingArt({
    required this.assets,
    required this.icon,
    required this.tint,
    required this.active,
  });

  final List<String> assets;
  final IconData icon;
  final Color tint;
  final bool active;

  static const _tileColors = [Color(0xFFFFF9E9), Color(0xFFFFFBF4), Color(0xFFF5F1FA)];

  @override
  Widget build(BuildContext context) {
    final animate = active && !MediaQuery.of(context).disableAnimations;
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: AspectRatio(
          aspectRatio: 1.8,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(32),
            child: ColoredBox(
              color: tint,
              child: TweenAnimationBuilder<double>(
                key: ValueKey(animate),
                tween: Tween(begin: animate ? 0.0 : 1.0, end: 1.0),
                duration: animate ? const Duration(milliseconds: 1200) : Duration.zero,
                builder: (context, time, _) {
                  final sparkle = Curves.easeOutCubic.transform(
                    ((time - .35) / .65).clamp(0.0, 1.0).toDouble(),
                  );
                  return LayoutBuilder(
                    builder: (context, size) {
                      final width = size.maxWidth;
                      final height = size.maxHeight;
                      return ExcludeSemantics(
                        child: Stack(
                          children: [
                            Positioned(
                              left: width * .23,
                              top: height * .07,
                              width: width * .57,
                              height: height * .79,
                              child: DecoratedBox(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(100),
                                  color: Colors.white.withAlpha(84),
                                ),
                              ),
                            ),
                            _sparkle(
                              icon: Icons.auto_awesome_rounded,
                              color: const Color(0xFF946720),
                              left: width * .09,
                              top: height * .14,
                              progress: sparkle,
                            ),
                            _sparkle(
                              icon: Icons.nightlight_round,
                              color: const Color(0xFF7D6792),
                              left: width * .86,
                              top: height * .12,
                              progress: sparkle,
                            ),
                            _sparkle(
                              icon: Icons.eco_outlined,
                              color: const Color(0xFF5D8A85),
                              left: width * .11,
                              top: height * .74,
                              progress: sparkle,
                            ),
                            _sparkle(
                              icon: Icons.star_rounded,
                              color: const Color(0xFF946720),
                              left: width * .88,
                              top: height * .73,
                              progress: sparkle,
                            ),
                            _card(0, width * .13, height * .38, width * .26, -.13, time),
                            _card(2, width * .62, height * .37, width * .26, .13, time),
                            _card(1, width * .34, height * .21, width * .32, -.035, time),
                          ],
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _sparkle({
    required IconData icon,
    required Color color,
    required double left,
    required double top,
    required double progress,
  }) {
    return Positioned(
      left: left,
      top: top,
      child: Opacity(
        opacity: progress,
        child: Transform.translate(
          offset: Offset(0, (1 - progress) * 10),
          child: Transform.rotate(
            angle: (1 - progress) * .25,
            child: Icon(icon, size: 18, color: color),
          ),
        ),
      ),
    );
  }

  Widget _card(
    int index,
    double left,
    double top,
    double width,
    double angle,
    double time,
  ) {
    final delay = index * .12;
    final progress = ((time - delay) / .58).clamp(0.0, 1.0).toDouble();
    final eased = Curves.easeOutCubic.transform(progress);
    final scale = .78 + .22 * Curves.easeOutBack.transform(progress);
    return Positioned(
      left: left,
      top: top,
      width: width,
      child: Opacity(
        opacity: eased,
        child: Transform.translate(
          offset: Offset(0, 20 * (1 - eased)),
          child: Transform.rotate(
            angle: angle * eased,
            child: Transform.scale(
              scale: scale,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: _tileColors[index],
                  borderRadius: BorderRadius.circular(15),
                  boxShadow: const [
                    BoxShadow(
                      blurRadius: 12,
                      offset: Offset(0, 5),
                      color: Color(0x24463222),
                    ),
                  ],
                ),
                child: Padding(
                  padding: const EdgeInsets.all(5),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(11),
                    child: AspectRatio(
                      aspectRatio: 1.2,
                      child: Image.asset(
                        'assets/activity_cards/${assets[index]}.webp',
                        fit: BoxFit.cover,
                        errorBuilder: (context, error, stackTrace) =>
                            Icon(icon, color: const Color(0xFF5D8A85)),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
