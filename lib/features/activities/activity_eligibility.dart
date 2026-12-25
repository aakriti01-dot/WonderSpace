enum EligibilityFailure {
  age,
  duration,
  groupSize,
  missingMaterials,
  prohibitedMaterials,
  unknownMetadata,
}

class ActivityRequirements {
  const ActivityRequirements({
    this.age,
    this.maxMinutes,
    this.groupSize,
    this.availableMaterials,
    this.prohibitedMaterials = const {},
  });

  final int? age;
  final int? maxMinutes;
  final int? groupSize;
  final Set<String>? availableMaterials;
  final Set<String> prohibitedMaterials;
}

List<String>? _materialList(Object? value) {
  final Iterable<String> entries;
  if (value is String) {
    entries = value.split(RegExp(r'\r?\n'));
  } else if (value is List && value.every((item) => item is String)) {
    entries = value.cast<String>();
  } else {
    return null;
  }
  return entries
      .map((item) => item.trim())
      .where((item) => item.isNotEmpty)
      .toList();
}

Set<String> _normalize(Iterable<String> items) => items
    .map((item) => item.trim().toLowerCase())
    .where((item) => item.isNotEmpty)
    .toSet();

List<String>? essentialActivityMaterials(Map<String, Object?> activity) {
  if (activity.containsKey('essentialMaterials')) {
    return _materialList(activity['essentialMaterials']);
  }
  final legacy = _materialList(activity['materials']);
  if (legacy == null || !activity.containsKey('optionalMaterials'))
    return legacy;
  final optional = _materialList(activity['optionalMaterials']);
  if (optional == null) return null;
  final optionalNames = _normalize(optional);
  return legacy
      .where((item) => !optionalNames.contains(item.toLowerCase()))
      .toList();
}

Set<EligibilityFailure> activityFailures(
  Map<String, Object?> activity,
  ActivityRequirements requirements,
) {
  final failures = <EligibilityFailure>{};

  void range(
    int? wanted,
    String first,
    String last,
    EligibilityFailure reason,
  ) {
    if (wanted == null) return;
    final min = activity[first];
    final max = activity[last];
    if (min is! int || max is! int || min < 1 || max < min) {
      failures.add(EligibilityFailure.unknownMetadata);
    } else if (wanted < min || wanted > max) {
      failures.add(reason);
    }
  }

  range(requirements.age, 'minAge', 'maxAge', EligibilityFailure.age);
  range(
    requirements.groupSize,
    'minPlayers',
    'maxPlayers',
    EligibilityFailure.groupSize,
  );

  final limit = requirements.maxMinutes;
  final minutes = activity['minutes'];
  if (limit != null) {
    if (minutes is! int || minutes < 1) {
      failures.add(EligibilityFailure.unknownMetadata);
    } else if (minutes > limit) {
      failures.add(EligibilityFailure.duration);
    }
  }

  final available = requirements.availableMaterials;
  final prohibited = _normalize(requirements.prohibitedMaterials);
  if (available != null || prohibited.isNotEmpty) {
    final requiredItems = essentialActivityMaterials(activity);
    if (requiredItems == null) {
      failures.add(EligibilityFailure.unknownMetadata);
    } else {
      final essential = _normalize(requiredItems);
      if (available != null && !_normalize(available).containsAll(essential)) {
        failures.add(EligibilityFailure.missingMaterials);
      }
      if (essential.any(prohibited.contains)) {
        failures.add(EligibilityFailure.prohibitedMaterials);
      }
    }
  }
  return failures;
}

List<T> rankEligibleActivities<T>(
  Iterable<T> activities, {
  required ActivityRequirements requirements,
  required Map<String, Object?> Function(T activity) metadata,
  required num Function(T activity) score,
}) {
  final eligible = <({T activity, num points, int index})>[];
  for (final activity in activities) {
    if (activityFailures(metadata(activity), requirements).isNotEmpty) continue;
    eligible.add((
      activity: activity,
      points: score(activity),
      index: eligible.length,
    ));
  }
  eligible.sort((a, b) {
    final order = b.points.compareTo(a.points);
    return order == 0 ? a.index.compareTo(b.index) : order;
  });
  return eligible.map((item) => item.activity).toList();
}
