import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  static const Color background = Color(0xFFFFFBF7);
  static const Color lavender = Color(0xFFEAE2FA);
  static const Color deepPurple = Color(0xFF76649C);
  static const Color pink = Color(0xFFF8E1E5);
  static const Color yellow = Color(0xFFFFF0C9);
  static const Color sage = Color(0xFFE3EEDD);
  static const Color dark = Color(0xFF393344);
  static const Color muted = Color(0xFF898392);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 110),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Row(
                children: [
                  const WonderSpaceLogo(size: 45),
                  const SizedBox(width: 10),
                  Text(
                    'WonderSpace',
                    style: GoogleFonts.fredoka(
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: dark,
                    ),
                  ),
                  const Spacer(),
                  _HeaderButton(
                    icon: Icons.notifications_none_rounded,
                    onTap: () => _showMessage(context, 'Notifications'),
                  ),
                  const SizedBox(width: 10),
                  _HeaderButton(
                    icon: Icons.person_outline_rounded,
                    onTap: () => _showMessage(context, 'Profile'),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // Welcome
              Text(
                'Hello, Explorer! ✨',
                style: GoogleFonts.dmSans(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: deepPurple,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                'Ready for a little\nwonder today?',
                style: GoogleFonts.fredoka(
                  fontSize: 31,
                  height: 1.15,
                  fontWeight: FontWeight.w600,
                  color: dark,
                ),
              ),

              const SizedBox(height: 20),

              // Hero card
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [Color(0xFFEAE2FA), Color(0xFFF8E1E5)],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Little moments,\nbig discoveries!',
                            style: GoogleFonts.fredoka(
                              fontSize: 22,
                              height: 1.2,
                              fontWeight: FontWeight.w600,
                              color: dark,
                            ),
                          ),
                          const SizedBox(height: 9),
                          Text(
                            'Explore fun activities and create '
                            'beautiful memories together.',
                            style: GoogleFonts.dmSans(
                              fontSize: 12,
                              height: 1.5,
                              color: dark,
                            ),
                          ),
                          const SizedBox(height: 15),
                          ElevatedButton(
                            onPressed: () =>
                                _showMessage(context, 'Explore activities'),
                            style: ElevatedButton.styleFrom(
                              backgroundColor: deepPurple,
                              foregroundColor: Colors.white,
                              elevation: 0,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 17,
                                vertical: 10,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            child: Text(
                              'Explore now',
                              style: GoogleFonts.dmSans(
                                fontWeight: FontWeight.w700,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Expanded(flex: 2, child: _HeroIllustration()),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Categories
              _SectionHeading(
                title: 'Explore WonderSpace',
                subtitle: 'A world of fun is waiting!',
              ),
              const SizedBox(height: 15),

              Row(
                children: [
                  Expanded(
                    child: _CategoryCard(
                      title: 'Story World',
                      subtitle: 'Read & imagine',
                      icon: Icons.menu_book_rounded,
                      color: lavender,
                      iconColor: deepPurple,
                      onTap: () => _showMessage(context, 'Story World'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _CategoryCard(
                      title: 'Creative Corner',
                      subtitle: 'Make & create',
                      icon: Icons.palette_rounded,
                      color: pink,
                      iconColor: const Color(0xFFC16D83),
                      onTap: () => _showMessage(context, 'Creative Corner'),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _CategoryCard(
                      title: 'Play Zone',
                      subtitle: 'Play & learn',
                      icon: Icons.extension_rounded,
                      color: yellow,
                      iconColor: const Color(0xFFB78A36),
                      onTap: () => _showMessage(context, 'Play Zone'),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // Activity finder
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: sage,
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Row(
                  children: [
                    Container(
                      height: 48,
                      width: 48,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.75),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Icon(
                        Icons.search_rounded,
                        color: Color(0xFF64815E),
                        size: 27,
                      ),
                    ),
                    const SizedBox(width: 13),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Activity Finder',
                            style: GoogleFonts.fredoka(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: dark,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            'Find something fun to do today.',
                            style: GoogleFonts.dmSans(
                              fontSize: 11,
                              color: muted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => _showMessage(context, 'Activity Finder'),
                      icon: const Icon(
                        Icons.arrow_forward_rounded,
                        color: Color(0xFF64815E),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // Recommended activities
              _SectionHeading(
                title: 'Today’s little adventures',
                subtitle: 'Ideas for quality time together',
              ),
              const SizedBox(height: 15),

              _ActivityCard(
                title: 'Storytelling Time',
                description: 'Create a magical story together.',
                age: 'Ages 3–8',
                duration: '15 min',
                icon: Icons.auto_stories_rounded,
                color: lavender,
                iconColor: deepPurple,
                onTap: () => _showMessage(context, 'Storytelling Time'),
              ),
              const SizedBox(height: 12),
              _ActivityCard(
                title: 'Little Artists',
                description: 'Draw, colour and let imagination grow.',
                age: 'Ages 4–10',
                duration: '20 min',
                icon: Icons.brush_rounded,
                color: pink,
                iconColor: const Color(0xFFC16D83),
                onTap: () => _showMessage(context, 'Little Artists'),
              ),
              const SizedBox(height: 12),
              _ActivityCard(
                title: 'Puzzle Adventure',
                description: 'Solve puzzles and learn through play.',
                age: 'Ages 5–12',
                duration: '15 min',
                icon: Icons.extension_rounded,
                color: yellow,
                iconColor: const Color(0xFFB78A36),
                onTap: () => _showMessage(context, 'Puzzle Adventure'),
              ),

              const SizedBox(height: 25),

              // Session planner
              Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: const Color(0xFFF4EDE4),
                  borderRadius: BorderRadius.circular(22),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.calendar_month_rounded,
                      size: 35,
                      color: Color(0xFFBA8065),
                    ),
                    const SizedBox(width: 13),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Session Planner',
                            style: GoogleFonts.fredoka(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                              color: dark,
                            ),
                          ),
                          const SizedBox(height: 3),
                          Text(
                            'Plan meaningful moments for your little ones.',
                            style: GoogleFonts.dmSans(
                              fontSize: 11,
                              color: muted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: () => _showMessage(context, 'Session Planner'),
                      icon: const Icon(
                        Icons.arrow_forward_rounded,
                        color: Color(0xFFBA8065),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const _DashboardNavigation(),
    );
  }

  static void _showMessage(BuildContext context, String feature) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('$feature coming soon!'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }
}

// LOGO
class WonderSpaceLogo extends StatelessWidget {
  final double size;

  const WonderSpaceLogo({super.key, this.size = 45});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: size,
      width: size,
      child: CustomPaint(
        painter: _RainbowCloudPainter(),
        child: Icon(
          Icons.cloud_rounded,
          size: size * 0.67,
          color: Colors.white,
        ),
      ),
    );
  }
}

class _RainbowCloudPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final rect = Rect.fromLTWH(
      size.width * 0.08,
      size.height * 0.08,
      size.width * 0.84,
      size.height * 0.84,
    );

    final colors = [
      const Color(0xFFEBA6B8),
      const Color(0xFFFFD477),
      const Color(0xFF9BC9A0),
      const Color(0xFF9DB8E8),
      const Color(0xFFC4A8E8),
    ];

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width * 0.085
      ..strokeCap = StrokeCap.round;

    for (int i = 0; i < colors.length; i++) {
      paint.color = colors[i];
      final inset = i * size.width * 0.055;
      canvas.drawArc(
        Rect.fromLTWH(
          rect.left + inset,
          rect.top + inset,
          rect.width - inset * 2,
          rect.height - inset * 2,
        ),
        3.2,
        2.8,
        false,
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

// HERO ILLUSTRATION
class _HeroIllustration extends StatelessWidget {
  const _HeroIllustration();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 145,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            top: 10,
            right: 5,
            child: Icon(
              Icons.star_rounded,
              size: 28,
              color: Colors.white.withValues(alpha: 0.9),
            ),
          ),
          Positioned(
            top: 35,
            left: 5,
            child: Icon(
              Icons.auto_awesome_rounded,
              size: 23,
              color: Colors.white,
            ),
          ),
          Container(
            height: 110,
            width: 110,
            decoration: BoxDecoration(
              color: Colors.white.withValues(alpha: 0.65),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.menu_book_rounded,
              size: 63,
              color: DashboardScreen.deepPurple,
            ),
          ),
          const Positioned(
            bottom: 4,
            right: 0,
            child: Icon(
              Icons.favorite_rounded,
              color: Color(0xFFE7A0B2),
              size: 28,
            ),
          ),
          const Positioned(
            bottom: 12,
            left: 0,
            child: Icon(Icons.star_rounded, color: Color(0xFFFFC65C), size: 30),
          ),
        ],
      ),
    );
  }
}

// HEADER BUTTON
class _HeaderButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _HeaderButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(14),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14),
        child: SizedBox(
          height: 42,
          width: 42,
          child: Icon(icon, color: DashboardScreen.deepPurple, size: 22),
        ),
      ),
    );
  }
}

// SECTION HEADING
class _SectionHeading extends StatelessWidget {
  final String title;
  final String subtitle;

  const _SectionHeading({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: GoogleFonts.fredoka(
            fontSize: 21,
            fontWeight: FontWeight.w600,
            color: DashboardScreen.dark,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          subtitle,
          style: GoogleFonts.dmSans(fontSize: 12, color: DashboardScreen.muted),
        ),
      ],
    );
  }
}

// CATEGORY CARD
class _CategoryCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final Color color;
  final Color iconColor;
  final VoidCallback onTap;

  const _CategoryCard({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.color,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: color,
      borderRadius: BorderRadius.circular(20),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 17, horizontal: 8),
          child: Column(
            children: [
              Icon(icon, size: 32, color: iconColor),
              const SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: GoogleFonts.fredoka(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: DashboardScreen.dark,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                subtitle,
                textAlign: TextAlign.center,
                style: GoogleFonts.dmSans(
                  fontSize: 9,
                  color: DashboardScreen.muted,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ACTIVITY CARD
class _ActivityCard extends StatelessWidget {
  final String title;
  final String description;
  final String age;
  final String duration;
  final IconData icon;
  final Color color;
  final Color iconColor;
  final VoidCallback onTap;

  const _ActivityCard({
    required this.title,
    required this.description,
    required this.age,
    required this.duration,
    required this.icon,
    required this.color,
    required this.iconColor,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(19),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(19),
        child: Padding(
          padding: const EdgeInsets.all(13),
          child: Row(
            children: [
              Container(
                height: 58,
                width: 58,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Icon(icon, size: 29, color: iconColor),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: GoogleFonts.fredoka(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: DashboardScreen.dark,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      description,
                      style: GoogleFonts.dmSans(
                        fontSize: 11,
                        color: DashboardScreen.muted,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Row(
                      children: [
                        const Icon(
                          Icons.access_time_rounded,
                          size: 13,
                          color: DashboardScreen.muted,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          duration,
                          style: GoogleFonts.dmSans(
                            fontSize: 10,
                            color: DashboardScreen.muted,
                          ),
                        ),
                        const SizedBox(width: 12),
                        const Icon(
                          Icons.child_care_rounded,
                          size: 14,
                          color: DashboardScreen.muted,
                        ),
                        const SizedBox(width: 3),
                        Text(
                          age,
                          style: GoogleFonts.dmSans(
                            fontSize: 10,
                            color: DashboardScreen.muted,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const Icon(
                Icons.arrow_forward_ios_rounded,
                size: 15,
                color: DashboardScreen.muted,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// BOTTOM NAVIGATION
class _DashboardNavigation extends StatelessWidget {
  const _DashboardNavigation();

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 15,
            offset: const Offset(0, -4),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 9),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavItem(
                icon: Icons.home_rounded,
                label: 'Home',
                selected: true,
                onTap: () {},
              ),
              _NavItem(
                icon: Icons.explore_outlined,
                label: 'Explore',
                onTap: () => DashboardScreen._showMessage(context, 'Explore'),
              ),
              _NavItem(
                icon: Icons.favorite_border_rounded,
                label: 'Favourites',
                onTap: () =>
                    DashboardScreen._showMessage(context, 'Favourites'),
              ),
              _NavItem(
                icon: Icons.calendar_month_outlined,
                label: 'Planner',
                onTap: () => DashboardScreen._showMessage(context, 'Planner'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _NavItem({
    required this.icon,
    required this.label,
    this.selected = false,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = selected ? DashboardScreen.deepPurple : DashboardScreen.muted;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: color, size: 23),
            const SizedBox(height: 4),
            Text(
              label,
              style: GoogleFonts.dmSans(
                fontSize: 10,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
