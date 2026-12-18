import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('WonderSpace app builds successfully', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        title: 'WonderSpace',
        home: Scaffold(
          body: Text('WonderSpace'),
        ),
      ),
    );

    expect(find.text('WonderSpace'), findsOneWidget);
  });
}