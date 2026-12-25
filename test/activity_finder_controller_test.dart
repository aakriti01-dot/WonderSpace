import 'package:flutter_test/flutter_test.dart';
import 'package:wonderspace/features/activities/activity_finder_controller.dart';
import 'package:wonderspace/models/user_profile.dart';

void main() {
  test('time suggestions do not relax age, group size or equipment', () {
    final finder = ActivityFinderController()
      ..minutes = 5
      ..noEquipment = true;
    final fits = <String, Object?>{
      'title': 'Shadow Tag',
      'minutes': 10,
      'minAge': 4,
      'maxAge': 12,
      'minPlayers': 1,
      'maxPlayers': 8,
      'materials': '',
    };
    final activities = [
      fits,
      {...fits, 'title': 'Requires equipment', 'minutes': 6, 'materials': 'Ball'},
      {...fits, 'title': 'Too young', 'minutes': 7, 'maxAge': 5},
      {...fits, 'title': 'Bigger group', 'minutes': 8, 'minPlayers': 3},
    ];
    final before = finder.evaluate(activities);
    expect(before.matches, isEmpty);
    expect(before.nextTime, 10);

    finder.minutes = before.nextTime!;
    final after = finder.evaluate(activities);
    expect(after.matches.map((row) => row['title']), ['Shadow Tag']);
    expect(finder.age, 7);
    expect(finder.players, 2);
    expect(finder.noEquipment, isTrue);
  });

  test('only an active admin profile can manage activities', () {
    expect(UserProfile.fromRecord({'role': 'parent', 'isActive': true}).canManageActivities, isFalse);
    expect(UserProfile.fromRecord({'role': 'admin', 'isActive': false}).canManageActivities, isFalse);
    expect(UserProfile.fromRecord({'role': 'admin', 'isActive': true}).canManageActivities, isTrue);
  });
}
