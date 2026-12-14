
import '../models/craft_model.dart';

class CraftService {
  final List<CraftModel> _crafts = const [
    CraftModel(
      id: 'craft_001',
      title: 'Paper Butterfly',
      description: 'Create a colourful butterfly using paper.',
      imageUrl: '',
      ageRange: '4–8 years',
      durationMinutes: 20,
      isPublished: true,
      materials: [
        CraftMaterial(name: 'Colourful paper', isEssential: true),
        CraftMaterial(name: 'Child-safe scissors', isEssential: true),
        CraftMaterial(name: 'Glue stick', isEssential: true),
        CraftMaterial(name: 'Crayons'),
        CraftMaterial(name: 'Googly eyes'),
      ],
      steps: [
        'Choose a colourful sheet of paper.',
        'Fold the paper in half.',
        'Draw and cut out a butterfly shape with adult supervision.',
        'Decorate the butterfly using crayons.',
        'Attach googly eyes if available.',
        'Allow the glue to dry.',
      ],
    ),
    CraftModel(
      id: 'craft_002',
      title: 'Paper Flower',
      description: 'Make beautiful flowers using coloured paper.',
      imageUrl: '',
      ageRange: '5–10 years',
      durationMinutes: 25,
      isPublished: true,
      materials: [
        CraftMaterial(name: 'Coloured paper', isEssential: true),
        CraftMaterial(name: 'Glue', isEssential: true),
        CraftMaterial(name: 'Child-safe scissors', isEssential: true),
        CraftMaterial(name: 'Pencils'),
      ],
      steps: [
        'Choose your favourite coloured paper.',
        'Draw several flower petals.',
        'Cut out the petals with adult supervision.',
        'Arrange the petals into a flower shape.',
        'Glue the petals together.',
        'Allow your flower to dry.',
      ],
    ),
    CraftModel(
      id: 'craft_003',
      title: 'Paper Plate Mask',
      description: 'Create a fun animal mask using a paper plate.',
      imageUrl: '',
      ageRange: '6–12 years',
      durationMinutes: 30,
      isPublished: true,
      materials: [
        CraftMaterial(name: 'Paper plate', isEssential: true),
        CraftMaterial(name: 'Child-safe scissors', isEssential: true),
        CraftMaterial(name: 'Paint or crayons', isEssential: true),
        CraftMaterial(name: 'Glue', isEssential: true),
        CraftMaterial(name: 'Decorative feathers'),
      ],
      steps: [
        'Choose an animal for your mask.',
        'Take a paper plate.',
        'Ask an adult to help prepare the eye openings.',
        'Decorate the plate like your chosen animal.',
        'Attach optional decorations.',
        'Allow everything to dry before wearing the mask.',
      ],
    ),
  ];

  List<CraftModel> getPublishedCrafts() {
    return _crafts
        .where((craft) => craft.isPublished)
        .toList();
  }

  CraftModel? getCraftById(String id) {
    for (final craft in _crafts) {
      if (craft.id == id && craft.isPublished) {
        return craft;
      }
    }
    return null;
  }
}
