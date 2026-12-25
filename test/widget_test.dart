import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wonderspace/screens/splash_screen.dart';

void main() {
  testWidgets('Splash loads its artwork and opens the supplied next screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: SplashScreen(nextScreen: Scaffold(body: Text('Next screen'))),
      ),
    );
    final image = tester.widget<Image>(find.byType(Image));
    expect((image.image as AssetImage).assetName, 'assets/images/wonderspace_splash.png');
    expect(find.text('Next screen'), findsNothing);

    await tester.pump(const Duration(seconds: 7));
    await tester.pumpAndSettle();
    expect(find.text('Next screen'), findsOneWidget);
  });
}
