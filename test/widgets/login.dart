import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:stars_mobile/main.dart';

void main() {
  setup() async {
    //
  }

  testWidgets('valid credentials navigate to main page', (
    WidgetTester tester,
  ) async {
    // await tester.pumpWidget(
    //   ChangeNotifierProvider(
    //   //
    //   ),
    // );
    await tester.pumpAndSettle();

    // verify UI elements exist
    expect(find.text('Login'), findsWidgets);
    expect(find.byType(TextFormField), findsNWidgets(2)); // Email & Password

    // enters credentials
    await tester.enterText(
      find.byType(TextFormField).first,
      'test@example.com',
    );
    await tester.enterText(find.byType(TextFormField).last, 'Password1');

    // taps the login button
    await tester.tap(find.text('Login'));
    await tester.pumpAndSettle();

    // verify it navigates away from the login screen??
  });
}
