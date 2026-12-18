
import 'package:material_ui/material_ui.dart';
import 'package:google_fonts/google_fonts.dart';

class ActivityDetailsScreen extends StatelessWidget {
  final String title;
  final String description;
  final String imageUrl;
  final String ageRange;
  final String duration;
  final String activityType;
  final String playerType;
  final List<String> materials;
  final List<String> instructions;

  const ActivityDetailsScreen({
    super.key,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.ageRange,
    required this.duration,
    required this.activityType,
    required this.playerType,
    required this.materials,
    required this.instructions,
  });

  static const Color cream = Color(0xFFFAF7F2);
  static const Color teal = Color(0xFF5D8A85);
  static const Color terracotta = Color(0xFFBA6D4D);
  static const Color mustard = Color(0xFFD9AE54);
  static const Color dark = Color(0xFF303B38);

  TextStyle get headingStyle => GoogleFonts.fredoka(
    fontSize: 23,
    fontWeight: FontWeight.w700,
    color: dark,
  );

  TextStyle get bodyStyle => GoogleFonts.nunito(
    fontSize: 15,
    fontWeight: FontWeight.w600,
    color: const Color(0xFF77736C),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: cream,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 12, 20, 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // APP BAR
                    Row(
                      children: [
                        IconButton(
                          onPressed: () => Navigator.pop(context),
                          icon: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            color: teal,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          'ACTIVITY DETAILS',
                          style: GoogleFonts.nunito(
                            fontSize: 13,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.5,
                            color: teal,
                          ),
                        ),
                        const Spacer(),
                        const SizedBox(width: 48),
                      ],
                    ),

                    const SizedBox(height: 18),

                    // ACTIVITY IMAGE
                    ClipRRect(
                      borderRadius: BorderRadius.circular(25),
                      child: SizedBox(
                        height: 235,
                        width: double.infinity,
                        child: imageUrl.isNotEmpty
                            ? Image.network(
                          imageUrl,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) =>
                              _imagePlaceholder(),
                        )
                            : _imagePlaceholder(),
                      ),
                    ),

                    const SizedBox(height: 22),

                    // TITLE
                    Text(
                      title,
                      style: GoogleFonts.fredoka(
                        fontSize: 32,
                        fontWeight: FontWeight.w700,
                        color: teal,
                      ),
                    ),

                    const SizedBox(height: 9),

                    Text(description, style: bodyStyle),

                    const SizedBox(height: 25),

                    // ACTIVITY INFORMATION
                    Text('A little activity info ✨', style: headingStyle),

                    const SizedBox(height: 15),

                    GridView.count(
                      crossAxisCount: 2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                      childAspectRatio: 1.65,
                      children: [
                        _infoCard(
                          Icons.cake_outlined,
                          'Age Group',
                          ageRange,
                          teal,
                        ),
                        _infoCard(
                          Icons.schedule_rounded,
                          'Duration',
                          duration,
                          terracotta,
                        ),
                        _infoCard(
                          Icons.home_outlined,
                          'Activity Type',
                          activityType,
                          mustard,
                        ),
                        _infoCard(
                          Icons.people_outline_rounded,
                          'Players',
                          playerType,
                          teal,
                        ),
                      ],
                    ),

                    const SizedBox(height: 28),

                    // MATERIALS
                    _sectionTitle(
                      Icons.backpack_outlined,
                      'What you will need',
                    ),

                    const SizedBox(height: 13),

                    _contentCard(
                      child: materials.isEmpty
                          ? Text(
                        'No materials required.',
                        style: bodyStyle,
                      )
                          : Column(
                        children: materials
                            .map(
                              (item) => _bulletItem(
                            item,
                            Icons.check_circle_outline_rounded,
                            teal,
                          ),
                        )
                            .toList(),
                      ),
                    ),

                    const SizedBox(height: 27),

                    // INSTRUCTIONS
                    _sectionTitle(
                      Icons.auto_awesome_rounded,
                      'Let the fun begin!',
                    ),

                    const SizedBox(height: 13),

                    _contentCard(
                      child: instructions.isEmpty
                          ? Text(
                        'Instructions coming soon!',
                        style: bodyStyle,
                      )
                          : Column(
                        children: List.generate(
                          instructions.length,
                              (index) => _instructionItem(
                            index + 1,
                            instructions[index],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 25),

                    // BOTTOM MESSAGE
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: const Color(0xFFE7EFEB),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.auto_awesome,
                            color: mustard,
                            size: 28,
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'Every little moment can become a wonderful adventure!',
                              style: GoogleFonts.fredoka(
                                fontSize: 17,
                                fontWeight: FontWeight.w500,
                                color: teal,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _imagePlaceholder() {
    return Container(
      color: const Color(0xFFE7EFEB),
      child: const Center(
        child: Icon(
          Icons.toys_rounded,
          size: 75,
          color: teal,
        ),
      ),
    );
  }

  Widget _infoCard(
      IconData icon,
      String label,
      String value,
      Color accent,
      ) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFFEAE3D9),
        ),
      ),
      child: Row(
        children: [
          Icon(icon, color: accent, size: 25),
          const SizedBox(width: 9),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: GoogleFonts.nunito(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF827D75),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.nunito(
                    fontSize: 14,
                    fontWeight: FontWeight.w900,
                    color: dark,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(IconData icon, String title) {
    return Row(
      children: [
        Icon(icon, color: terracotta, size: 25),
        const SizedBox(width: 9),
        Expanded(
          child: Text(title, style: headingStyle),
        ),
      ],
    );
  }

  Widget _contentCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFEAE3D9),
        ),
      ),
      child: child,
    );
  }

  Widget _bulletItem(
      String text,
      IconData icon,
      Color color,
      ) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 11),
          Expanded(
            child: Text(text, style: bodyStyle),
          ),
        ],
      ),
    );
  }

  Widget _instructionItem(
      int number,
      String instruction,
      ) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 17),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 32,
            width: 32,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: const Color(0xFFE7EFEB),
              borderRadius: BorderRadius.circular(11),
            ),
            child: Text(
              '$number',
              style: GoogleFonts.fredoka(
                fontSize: 17,
                fontWeight: FontWeight.w700,
                color: teal,
              ),
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(
                instruction,
                style: bodyStyle,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
