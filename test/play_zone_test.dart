import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wonderspace/features/activities/activity_library.dart';

void main() {
  testWidgets('opens Play Zone, filters outdoor games, and awards a star', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(900, 1000));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const MaterialApp(home: ActivityLibraryScreen()));

    await tester.ensureVisible(find.text('Play Zone'));
    await tester.tap(find.text('Play Zone'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('☀️ Outdoors'));
    await tester.pumpAndSettle();
    expect(find.text('Freeze Dance'), findsNothing);

    final hunt = find.text('Nature Colour Hunt');
    await tester.scrollUntilVisible(
      hunt,
      150,
      scrollable: find.byType(Scrollable).first,
    );
    await tester.tap(hunt);
    await tester.pumpAndSettle();

    for (final label in [
      'Start game',
      'Next step',
      'Next step',
      'Finish game',
    ]) {
      final button = find.widgetWithText(FilledButton, label);
      await tester.ensureVisible(button);
      await tester.tap(button);
      await tester.pumpAndSettle();
    }

    expect(find.text('⭐ You earned a star!'), findsOneWidget);
    final back = find.widgetWithText(FilledButton, 'Back to Play Zone');
    await tester.ensureVisible(back);
    await tester.tap(back);
    await tester.pumpAndSettle();
    expect(find.text('⭐ Stars this visit: 1'), findsOneWidget);
  });
}
