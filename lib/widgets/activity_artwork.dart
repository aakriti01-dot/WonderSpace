import 'package:flutter/material.dart';

const activityArtwork = <String, String>{
  'The Lion and the Mouse': 'the_lion_and_the_mouse',
  'The Little Seed': 'the_little_seed',
  'The Tortoise and the Hare': 'the_tortoise_and_the_hare',
  'The Ugly Duckling': 'the_ugly_duckling',
  'The Thirsty Crow': 'the_thirsty_crow',
  'The Fox and the Grapes': 'the_fox_and_the_grapes',
  'The Boy Who Cried Wolf': 'the_boy_who_cried_wolf',
  'The Ant and the Grasshopper': 'the_ant_and_the_grasshopper',
  'The Three Little Pigs': 'the_three_little_pigs',
  'The Honest Woodcutter': 'the_honest_woodcutter',
  'Freeze Dance': 'freeze_dance',
  'Sock Toss': 'sock_toss',
  'Story Charades': 'story_charades',
  'Nature Colour Hunt': 'nature_colour_hunt',
  'Shadow Tag': 'shadow_tag',
  'Pattern Parade': 'pattern_parade',
  'Leaf Rubbings': 'leaf_rubbings',
  'Paper Chain Craft': 'paper_chain_craft',
};

const creativeActivityArtwork = <String, String>{
  'Bookmark Making': 'bookmark-making',
  'Cardboard Tube Crafts': 'cardboard-tube-crafts',
  'Handprint Art': 'handprint-art',
  'Nature Collage': 'nature-collage',
  'Paper Butterflies': 'paper-butterflies',
  'Paper Flowers': 'paper-flowers',
  'Paper Plate Animals': 'paper-plate-animals',
  'Rock Painting': 'rock-painting',
};

class ActivityArtwork extends StatelessWidget {
  const ActivityArtwork({
    super.key,
    required this.title,
    required this.fallbackIcon,
    required this.fallbackColor,
    this.fit = BoxFit.cover,
  });

  final String title;
  final IconData fallbackIcon;
  final Color fallbackColor;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    final illustration = activityArtwork[title];
    final craft = creativeActivityArtwork[title];
    final assetPath = illustration != null
        ? 'assets/activity_illustrations/$illustration.webp'
        : craft != null
        ? 'assets/activity_cards/$craft.webp'
        : null;

    if (assetPath == null) {
      return Center(child: Icon(fallbackIcon, color: fallbackColor, size: 30));
    }

    return Image.asset(
      assetPath,
      fit: fit,
      errorBuilder: (context, error, stackTrace) {
        return Center(
          child: Icon(fallbackIcon, color: fallbackColor, size: 30),
        );
      },
    );
  }
}
