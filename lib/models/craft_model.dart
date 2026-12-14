
class CraftModel {
  final String id;
  final String title;
  final String description;
  final String imageUrl;
  final String ageRange;
  final int durationMinutes;
  final List<CraftMaterial> materials;
  final List<String> steps;
  final bool isPublished;

  const CraftModel({
    required this.id,
    required this.title,
    required this.description,
    required this.imageUrl,
    required this.ageRange,
    required this.durationMinutes,
    required this.materials,
    required this.steps,
    this.isPublished = false,
  });
}

class CraftMaterial {
  final String name;
  final bool isEssential;

  const CraftMaterial({
    required this.name,
    this.isEssential = false,
  });
}
