import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wonderspace/features/activities/activity_eligibility.dart';
import 'package:wonderspace/features/activities/activity_finder_screen.dart';

const eligible = <String, Object?>{
  'title': 'Nature Colour Hunt',
  'minutes': 15,
  'minAge': 4,
  'maxAge': 12,
  'minPlayers': 1,
  'maxPlayers': 8,
  'materials': '',
  'library': 'play',
  'setting': 'outdoor',
};

void main() {
  test(
    'age, duration, group size and essential materials exclude before scoring',
    () {
      final data = <Map<String, Object?>>[
        {...eligible, 'id': 'fits'},
        {...eligible, 'id': 'wrong age', 'minAge': 8},
        {...eligible, 'id': 'too long', 'minutes': 16},
        {...eligible, 'id': 'wrong group', 'minPlayers': 3},
        {...eligible, 'id': 'needs paper', 'materials': 'Paper'},
        {...eligible, 'id': 'unknown players', 'maxPlayers': null},
        {...eligible, 'id': 'unknown materials', 'materials': null},
        {
          ...eligible,
          'id': 'optional only',
          'essentialMaterials': <String>[],
          'optionalMaterials': ['Stickers'],
        },
      ];
      final called = <String>[];
      final result = rankEligibleActivities(
        data,
        requirements: const ActivityRequirements(
          age: 7,
          maxMinutes: 15,
          groupSize: 2,
          availableMaterials: <String>{},
        ),
        metadata: (row) => row,
        score: (row) {
          final id = row['id'] as String;
          called.add(id);
          return id == 'optional only' ? 10 : 5;
        },
      );
      expect(called, ['fits', 'optional only']);
      expect(result.map((row) => row['id']), ['optional only', 'fits']);
    },
  );

  test('explicitly prohibited essentials still exclude when inventory is unrestricted', () {
    expect(
      activityFailures({
        ...eligible,
        'essentialMaterials': ['Tape'],
      }, const ActivityRequirements(prohibitedMaterials: {' TAPE '})),
      {EligibilityFailure.prohibitedMaterials},
    );
  });

  testWidgets(
    'phone-sized Finder recovers from empty results by changing only time',
    (tester) async {
      await tester.binding.setSurfaceSize(const Size(412, 915));
      addTearDown(() => tester.binding.setSurfaceSize(null));
      await tester.pumpWidget(
        MaterialApp(
          home: ActivityFinderScreen(
            activities: [
              eligible,
              {...eligible, 'title': 'Shadow Tag', 'minutes': 10},
            ],
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('2 activities fit'), findsOneWidget);
      expect(
        tester.getTopLeft(find.text('Shadow Tag')).dx,
        greaterThan(tester.getTopLeft(find.text('Nature Colour Hunt')).dx),
      );

      await tester.tap(find.text('Up to 15 min'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('5 minutes'));
      await tester.pumpAndSettle();
      expect(find.text('No activities match yet'), findsOneWidget);

      await tester.tap(find.text('Try 10 minutes'));
      await tester.pumpAndSettle();
      expect(find.text('1 activity fits'), findsOneWidget);
      expect(find.text('Shadow Tag'), findsOneWidget);
      expect(find.text('Age 7'), findsOneWidget);
      expect(find.text('2 players'), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
