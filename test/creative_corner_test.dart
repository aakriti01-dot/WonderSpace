import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wonderspace/models/craft_model.dart';
import 'package:wonderspace/screens/creative_corner_screen.dart';
import 'package:wonderspace/services/craft_service.dart';

const butterfly = CraftModel(
  id: 'butterfly',
  title: 'Paper Butterfly',
  description: '',
  imageUrl: '',
  ageRange: '4–8 years',
  durationMinutes: 20,
  materials: [
    CraftMaterial(name: 'Paper', isEssential: true),
    CraftMaterial(name: 'Crayons'),
  ],
  steps: ['Fold the paper.', 'Decorate it.'],
  isPublished: true,
);

class TestCraftService extends CraftService {
  bool fail = false;

  @override
  Future<List<CraftModel>> getPublishedCrafts() async {
    if (fail) throw Exception('Offline');
    return [butterfly];
  }
}

void main() {
  test('shared activity documents map to craft details', () {
    final craft = CraftModel.fromMap('butterfly', {
      'title': 'Paper Butterfly',
      'minAge': 4,
      'maxAge': 8,
      'minutes': 20,
      'materials': 'Paper\nCrayons',
      'instructions': 'Fold the paper.\nDecorate it.',
      'status': 'published',
    });
    expect(craft.ageRange, '4–8 years');
    expect(craft.durationMinutes, 20);
    expect(craft.materials.map((item) => item.name), ['Paper', 'Crayons']);
    expect(craft.steps, butterfly.steps);
    expect(craft.isPublished, isTrue);
  });

  test('craft documents round trip', () {
    final craft = CraftModel.fromMap(butterfly.id, butterfly.toMap());
    expect(craft.materials.last.isEssential, isFalse);
    expect(craft.steps, butterfly.steps);
  });

  testWidgets('searches and opens craft details', (tester) async {
    await tester.pumpWidget(
      MaterialApp(home: CreativeCornerScreen(craftService: TestCraftService())),
    );
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'missing');
    await tester.pump();
    expect(find.text('No craft activities found.'), findsOneWidget);
    await tester.enterText(find.byType(TextField), ' butterfly ');
    await tester.pump();
    await tester.ensureVisible(find.text('Paper Butterfly'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Paper Butterfly'));
    await tester.pumpAndSettle();
    expect(find.text('Craft Details'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Step-by-Step Instructions'),
      200,
      scrollable: find.byType(Scrollable).last,
    );
    expect(find.text('Fold the paper.'), findsOneWidget);
  });

  testWidgets('retries after a loading error', (tester) async {
    final service = TestCraftService()..fail = true;
    await tester.pumpWidget(
      MaterialApp(home: CreativeCornerScreen(craftService: service)),
    );
    await tester.pumpAndSettle();
    expect(find.text('Unable to load craft activities.'), findsOneWidget);
    service.fail = false;
    await tester.ensureVisible(find.text('Try Again'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Try Again'));
    await tester.pumpAndSettle();
    expect(find.text('Paper Butterfly'), findsOneWidget);
  });
}
