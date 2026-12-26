

import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wonderspace/screens/splash_screen.dart';

void main() {
  group('SplashScreen Tests', () {
    testWidgets('Displays the WonderSpace logo', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          home: SplashScreen(
            nextScreen: const Scaffold(
              body: Text('Next Screen'),
            ),
          ),
        ),
      );

      expect(find.byType(SplashScreen), findsOneWidget);
      expect(find.byType(Image), findsOneWidget);

      await tester.pumpWidget(const SizedBox());
    });

    testWidgets('Navigates to the next screen after 7 seconds',
            (tester) async {
          await tester.pumpWidget(
            MaterialApp(
              home: SplashScreen(
                nextScreen: const Scaffold(
                  body: Text('Next Screen'),
                ),
              ),
            ),
          );

          expect(find.text('Next Screen'), findsNothing);

          await tester.pump(const Duration(seconds: 7));
          await tester.pump(const Duration(milliseconds: 1000));

          expect(find.text('Next Screen'), findsOneWidget);
        });
  });
}
