import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wonderspace/features/activities/activity_library.dart';

void main() {
  testWidgets('activity details show materials and ordered steps', (
    tester,
  ) async {
    await tester.binding.setSurfaceSize(const Size(900, 1000));
    addTearDown(() => tester.binding.setSurfaceSize(null));
    await tester.pumpWidget(const MaterialApp(home: ActivityLibraryScreen()));
    final title = find.text('Paper Chain Craft');
    await tester.ensureVisible(title);
    await tester.pumpAndSettle();
    await tester.tap(title);
    await tester.pumpAndSettle();
    expect(find.text('Ages 6–12'), findsOneWidget);
    expect(find.text('20 min'), findsOneWidget);
    expect(find.text('Paper strips, Glue or tape'), findsOneWidget);
    expect(find.text('1. Join one paper strip into a loop.'), findsOneWidget);
  });
}
