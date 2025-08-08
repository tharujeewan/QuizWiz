// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:quiz_app/app.dart'; // Changed from main.dart to app.dart

void main() {
  testWidgets('Quiz App loads correctly', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const QuizApp()); // Changed from MyApp to QuizApp
    
    // Verify that the app loads by checking for the splash screen
    expect(find.byType(Scaffold), findsWidgets);
    
    // Wait for the splash screen to transition to login screen
    await tester.pumpAndSettle(const Duration(seconds: 4));
    
    // Verify that we're on the login screen
    expect(find.text('Welcome Back!'), findsOneWidget);
    expect(find.text('Login to continue your learning journey'), findsOneWidget);
  });
}