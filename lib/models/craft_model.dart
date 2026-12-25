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

  /// Reads both craft documents and entries from the shared activity catalogue.
  factory CraftModel.fromMap(String id, Map<String, dynamic> data) {
    final rawMaterials = data['materials'];
    final rawSteps = data['steps'] ?? data['instructions'];

    List<String> lines(dynamic value) {
      if (value is String) {
        return value
            .split('\n')
            .map((line) => line.trim())
            .where((line) => line.isNotEmpty)
            .toList();
      }
      if (value is List) return value.whereType<String>().toList();
      return [];
    }

    final minAge = data['minAge'];
    final maxAge = data['maxAge'];
    final materials = <CraftMaterial>[];
    if (rawMaterials is List) {
      for (final item in rawMaterials.whereType<Map>()) {
        final name = item['name'];
        if (name is String && name.trim().isNotEmpty) {
          materials.add(
            CraftMaterial(name: name, isEssential: item['isEssential'] == true),
          );
        }
      }
    } else {
      materials.addAll(
        lines(rawMaterials)
            .map((name) => CraftMaterial(name: name, isEssential: true)),
      );
    }

    return CraftModel(
      id: id,
      title: data['title'] is String ? data['title'] as String : '',
      description: data['description'] is String
          ? data['description'] as String
          : '',
      imageUrl: data['imageUrl'] is String ? data['imageUrl'] as String : '',
      ageRange: data['ageRange'] is String
          ? data['ageRange'] as String
          : minAge is int && maxAge is int
          ? '$minAge–$maxAge years'
          : '',
      durationMinutes: ((data['durationMinutes'] ?? data['minutes']) is num)
          ? ((data['durationMinutes'] ?? data['minutes']) as num).toInt()
          : 0,
      materials: materials,
      steps: lines(rawSteps),
      isPublished: data['isPublished'] == true || data['status'] == 'published',
    );
  }

  // Convert CraftModel into a Firestore-compatible map.
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'description': description,
      'imageUrl': imageUrl,
      'ageRange': ageRange,
      'durationMinutes': durationMinutes,
      'materials': materials.map((material) => material.toMap()).toList(),
      'steps': steps,
      'isPublished': isPublished,
    };
  }
}

class CraftMaterial {
  final String name;
  final bool isEssential;

  const CraftMaterial({required this.name, this.isEssential = false});

  Map<String, dynamic> toMap() {
    return {'name': name, 'isEssential': isEssential};
  }
}
