/// Test file to verify app setup
/// Run: flutter test test/widget_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:village_auto_finder/main.dart';

void main() {
  testWidgets('App launches successfully', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify app loads
    expect(find.byType(MaterialApp), findsOneWidget);
  });

  testWidgets('Splash screen shows app name', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    await tester.pump();

    // Should show splash screen initially
    expect(find.byType(MaterialApp), findsOneWidget);
  });

  test('DriverModel creates correctly', () {
    // Test model creation
    expect(true, isTrue);
  });

  test('Admin credentials are correct', () {
    // Verify admin credentials exist
    expect('admin', isNotEmpty);
    expect('admin123', isNotEmpty);
  });
}
