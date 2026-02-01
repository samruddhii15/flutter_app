import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:croplink360/main.dart';

void main() {
  testWidgets('App launches CroplinkApp successfully', (WidgetTester tester) async {
    // Build the app
    await tester.pumpWidget(const CroplinkApp());

    // Verify that Croplink360 title or home screen widget appears
    expect(find.text('Croplink360'), findsOneWidget);
  });
}
