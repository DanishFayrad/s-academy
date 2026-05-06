import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:s_academy/main.dart';
import 'package:s_academy/providers/comment_provider.dart';
import 'package:s_academy/providers/file_provider.dart';
import 'package:s_academy/screens/main_screen.dart';

void main() {
  testWidgets('S Academy app launches successfully', (WidgetTester tester) async {
    // Build our app and trigger a frame
    await tester.pumpWidget(const SAcademyApp() as Widget);

    // Verify that the app bar is present with correct title
    expect(find.text('S Academy'), findsOneWidget);

    // Verify that back button is present (using arrow_back_ios)
    expect(find.byIcon(Icons.arrow_back_ios), findsOneWidget);

    // Verify that tabs are present
    expect(find.text('Description'), findsOneWidget);
    expect(find.text('Comments'), findsOneWidget);
    expect(find.text('Attach File'), findsOneWidget);
  });

  testWidgets('Description tab shows content', (WidgetTester tester) async {
    await tester.pumpWidget(const SAcademyApp() as Widget);

    // Verify description text is present
    expect(find.text('Zero To Millionaire'), findsOneWidget);
    expect(find.text('by Reach Yanes'), findsOneWidget);
  });

  testWidgets('Comments tab functionality', (WidgetTester tester) async {
    await tester.pumpWidget(const SAcademyApp() as Widget);

    // Tap on Comments tab
    await tester.tap(find.text('Comments'));
    await tester.pumpAndSettle();

    // Verify comment input fields are present
    expect(find.text('Add a comment'), findsOneWidget);
    expect(find.byIcon(Icons.send), findsOneWidget);

    // Verify existing comments are displayed
    expect(find.text('Pedrog Adelha'), findsOneWidget);
    expect(find.text('Aexandre Estolano'), findsOneWidget);
  });

  testWidgets('Add new comment functionality', (WidgetTester tester) async {
    await tester.pumpWidget(const SAcademyApp() as Widget);

    // Tap on Comments tab
    await tester.tap(find.text('Comments'));
    await tester.pumpAndSettle();

    // Enter comment
    await tester.enterText(
      find.byType(TextField).first,
      'This is a test comment',
    );

    // Tap send button
    await tester.tap(find.byIcon(Icons.send));
    await tester.pump();

    // Verify new comment appears
    expect(find.text('This is a test comment'), findsOneWidget);
  });

  testWidgets('Attach File tab shows files', (WidgetTester tester) async {
    await tester.pumpWidget(const SAcademyApp() as Widget);

    // Tap on Attach File tab
    await tester.tap(find.text('Attach File'));
    await tester.pumpAndSettle();

    // Verify file cards are present
    expect(find.text('Salveowell Account Creation.pdf'), findsOneWidget);
    expect(find.text('Salveowell Announcements.pdf'), findsOneWidget);
    expect(find.text('12.6 MB'), findsAtLeastNWidgets(2));

    // Verify download icons are present
    expect(find.byIcon(Icons.download), findsAtLeastNWidgets(2));
  });

  testWidgets('Back button navigates back', (WidgetTester tester) async {
    await tester.pumpWidget(const SAcademyApp() as Widget);

    // Verify back button exists and is tappable
    final backButton = find.byIcon(Icons.arrow_back_ios);
    expect(backButton, findsOneWidget);

    // Tap back button (should pop the route)
    await tester.tap(backButton);
    await tester.pump();

    // Since there's no previous route, app should still be there
    // This test just verifies the button doesn't crash
    expect(find.text('S Academy'), findsOneWidget);
  });

  testWidgets('Tab switching works correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const SAcademyApp() as Widget);

    // Initially on Description tab
    expect(find.text('Zero To Millionaire'), findsOneWidget);

    // Switch to Comments tab
    await tester.tap(find.text('Comments'));
    await tester.pumpAndSettle();
    expect(find.text('Add a comment'), findsOneWidget);

    // Switch to Attach File tab
    await tester.tap(find.text('Attach File'));
    await tester.pumpAndSettle();
    expect(find.text('Salveowell Account Creation.pdf'), findsOneWidget);

    // Switch back to Description tab
    await tester.tap(find.text('Description'));
    await tester.pumpAndSettle();
    expect(find.text('Zero To Millionaire'), findsOneWidget);
  });
}

class SAcademyApp {
  const SAcademyApp();
}