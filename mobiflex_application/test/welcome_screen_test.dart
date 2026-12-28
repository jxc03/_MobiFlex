import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mobiflex_application/screens/welcome_screen.dart';
import 'package:mobiflex_application/screens/login_screen.dart';
import 'package:mobiflex_application/screens/register_screen.dart';

void main() {
  testWidgets('Welcome screen displays all authentication options', (
    tester,
  ) async {
    // Display the welcome screen in a test environment.
    await tester.pumpWidget(const MaterialApp(home: WelcomeScreen()));

    // Check that all three authentication options are visible.
    expect(find.text('Continue without account'), findsOneWidget);
    expect(find.text('Create account'), findsOneWidget);
    expect(find.text('Already have an account? Log in'), findsOneWidget);
  });
  testWidgets('Login opens from Welcome and allows returning', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: WelcomeScreen()));

    // Simulate pressing the login button.
    await tester.tap(find.text('Already have an account? Log in'));
    await tester.pumpAndSettle();

    expect(find.byType(LoginScreen), findsOneWidget);

    // Check that the back button returns to Welcome.
    await tester.pageBack();
    await tester.pumpAndSettle();

    expect(find.byType(WelcomeScreen), findsOneWidget);
  });

  testWidgets('Registration opens from Welcome and allows returning', (
    tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(home: WelcomeScreen()));

    // Simulate pressing the registration button.
    await tester.tap(find.text('Create account'));
    await tester.pumpAndSettle();

    expect(find.byType(RegisterScreen), findsOneWidget);

    // Check that the back button returns to Welcome.
    await tester.pageBack();
    await tester.pumpAndSettle();

    expect(find.byType(WelcomeScreen), findsOneWidget);
  });
}
