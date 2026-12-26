
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:wonderspace/screens/reset_password_screen.dart';

void main() {
  group('Reset Password Screen Tests', () {
    testWidgets('Displays the reset password screen',
            (WidgetTester tester) async {
          await tester.pumpWidget(
            const MaterialApp(
              home: ResetPasswordScreen(),
            ),
          );

          expect(find.byType(ResetPasswordScreen), findsOneWidget);
          expect(find.text('Forgot Your Password?'), findsOneWidget);
          expect(find.text('Email Address'), findsOneWidget);
          expect(find.text('Send Reset Link'), findsOneWidget);
          expect(find.byType(TextFormField), findsOneWidget);
        });

    testWidgets('Rejects an invalid email address',
            (WidgetTester tester) async {
          await tester.pumpWidget(
            const MaterialApp(
              home: ResetPasswordScreen(),
            ),
          );

          await tester.enterText(
            find.byType(TextFormField),
            'invalid-email',
          );

          await tester.tap(find.text('Send Reset Link'));
          await tester.pump();

          expect(
            find.text('Please enter a valid email address'),
            findsOneWidget,
          );
        });

    testWidgets('Rejects an empty email address',
            (WidgetTester tester) async {
          await tester.pumpWidget(
            const MaterialApp(
              home: ResetPasswordScreen(),
            ),
          );

          await tester.tap(find.text('Send Reset Link'));
          await tester.pump();

          expect(
            find.text('Please enter your email address'),
            findsOneWidget,
          );
        });
  });
}
