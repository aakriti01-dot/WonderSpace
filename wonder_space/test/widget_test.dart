import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:wonder_space/screens/firebase_test_login_screen.dart';

void main() {
  testWidgets('Firebase login screen displays correctly',
      (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: FirebaseTestLoginScreen(),
      ),
    );

    expect(find.text('Firebase Test Login'), findsOneWidget);
    expect(find.text('Sign in with your test account'), findsOneWidget);
    expect(find.text('Email address'), findsOneWidget);
    expect(find.text('Password'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
  });
}
