class ActivityModel {
  final String id;
  final String title;
  final String library;
  final int minAge;
  final int maxAge;
  final int minutes;
  final String setting;
  final int minPlayers;
  final int maxPlayers;
  final List<String> materials;
  final List<String> instructions;
  final String? story;

  const ActivityModel({
    required this.id,
    required this.title,
    required this.library,
    required this.minAge,
    required this.maxAge,
    required this.minutes,
    required this.setting,
    required this.minPlayers,
    required this.maxPlayers,
    required this.materials,
    required this.instructions,
    this.story,
  });

  factory ActivityModel.fromMap(
    String id,
    Map<String, dynamic> data,
  ) {
    List<String> parseLines(dynamic value) {
      if (value is! String || value.trim().isEmpty) return [];
      return value.split('\n').where((line) => line.trim().isNotEmpty).toList();
    }

    return ActivityModel(
      id: id,
      title: data['title'] as String? ?? '',
      library: data['library'] as String? ?? '',
      minAge: (data['minAge'] as num?)?.toInt() ?? 0,
      maxAge: (data['maxAge'] as num?)?.toInt() ?? 0,
      minutes: (data['minutes'] as num?)?.toInt() ?? 0,
      setting: data['setting'] as String? ?? 'either',
      minPlayers: (data['minPlayers'] as num?)?.toInt() ?? 1,
      maxPlayers: (data['maxPlayers'] as num?)?.toInt() ?? 1,
      materials: parseLines(data['materials']),
      instructions: parseLines(data['instructions']),
      story: data['story'] as String?,
    );
  }

  String get categoryLabel {
    switch (library) {
      case 'story':
        return 'Story World';
      case 'creative':
        return 'Creative Corner';
      case 'play':
        return 'Play Zone';
      default:
        return 'Activity';
    }
  }

  String get settingLabel {
    switch (setting) {
      case 'indoor':
        return 'Indoors';
      case 'outdoor':
        return 'Outdoors';
      default:
        return 'Indoors or outdoors';
    }
  }

  String get ageLabel => 'Ages $minAge–$maxAge';

  String get groupLabel {
    if (minPlayers == maxPlayers) {
      return minPlayers == 1 ? '1 child' : '$minPlayers children';
    }
    return '$minPlayers–$maxPlayers children';
  }
}
