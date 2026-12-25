import 'activity_eligibility.dart';
import 'published_activity_repository.dart';

class ActivityFinderController {
  int age = 7;
  int minutes = 15;
  int players = 2;
  bool noEquipment = false;

  ActivityRequirements _requirements({bool includeTime = true}) =>
      ActivityRequirements(
        age: age,
        maxMinutes: includeTime ? minutes : null,
        groupSize: players,
        availableMaterials: noEquipment ? const <String>{} : null,
      );

  ({List<Map<String, Object?>> matches, int? nextTime}) evaluate(
    List<Map<String, Object?>> rows,
  ) {
    final activities = [
      for (final row in rows)
        ActivityRecord(id: row['id']?.toString() ?? row['title']?.toString() ?? '', fields: row),
    ].where((activity) => activity.title?.trim().isNotEmpty ?? false).toList();

    final matches = rankEligibleActivities(
      activities,
      requirements: _requirements(),
      metadata: (activity) => activity.fields,
      score: (activity) => activity.minutes!,
    );

    int? suggestion;
    if (matches.isEmpty) {
      final withoutTime = _requirements(includeTime: false);
      for (final activity in activities) {
        final duration = activity.minutes;
        if (duration != null &&
            duration > minutes &&
            (suggestion == null || duration < suggestion) &&
            activityFailures(activity.fields, withoutTime).isEmpty) {
          suggestion = duration;
        }
      }
    }
    return (
      matches: [for (final activity in matches) activity.fields],
      nextTime: suggestion,
    );
  }
}
