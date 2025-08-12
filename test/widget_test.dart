// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:ebook/main.dart';

void main() {
  testWidgets('Flipbook shows pages and navigates', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // App bar title exists
    expect(find.text('English Flipbook'), findsOneWidget);

    // Page indicator starts at 1
    expect(find.textContaining('Page 1 of'), findsOneWidget);

    // Tap next and verify page indicator updates (allow animation duration)
    await tester.tap(find.byIcon(Icons.chevron_right));
    await tester.pumpAndSettle(const Duration(seconds: 2));

    expect(find.textContaining('Page 2 of'), findsOneWidget);

    // Tap previous and verify back to page 1
    await tester.tap(find.byIcon(Icons.chevron_left));
    await tester.pumpAndSettle(const Duration(seconds: 2));

    expect(find.textContaining('Page 1 of'), findsOneWidget);
  });
}
