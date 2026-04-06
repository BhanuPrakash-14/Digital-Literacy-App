import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:myfirstflutterproject/main.dart';

void main() {
  testWidgets('Login screen renders correctly', (WidgetTester tester) async {
    await tester.pumpWidget(const DigitalLiteracyApp());

    // Check login text and toggle prompt
    expect(find.text('Login'), findsOneWidget);
    expect(find.text("Don't have an account? Sign Up"), findsOneWidget);

    // Should have 2 text fields for login (email and password)
    expect(find.byType(TextFormField), findsNWidgets(2));
  });
}
