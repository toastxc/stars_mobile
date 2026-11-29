import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:stars_mobile/api/api.dart';
import 'package:stars_mobile/main.dart';
import 'package:stars_mobile/views/login.dart';
import '../mock_api.dart';

void main() {
  group('Login Widget Tests', () {
    tearDown(() {
      Get.reset();
    });

    testWidgets(
      'The app submits credentials, sets loggedIn to true, and navigates with 200',
      (WidgetTester tester) async {
        final mockApi = MockAPI(fakeStatusCode: 200);
        mockApi.loggedIn = false;
        Get.put<API>(mockApi);

        await tester.pumpWidget(const MaterialApp(home: LoginPage()));

        // checks if the logged-out form renders
        expect(find.text('Welcome.'), findsOneWidget);
        expect(find.text('Please, enter details below.'), findsOneWidget);
        expect(find.widgetWithText(TextField, "Username"), findsOneWidget);
        expect(find.widgetWithText(TextField, "Password"), findsOneWidget);

        // enter username and password to the TextFormFields

        await tester.enterText(
          find.widgetWithText(TextField, "Username"),
          'test_user',
        );
        await tester.pumpAndSettle();

        await tester.enterText(
          find.widgetWithText(TextField, "Password"),
          'test_password',
        );
        await tester.pumpAndSettle();

        await tester.tap(find.text('submit'));
        await tester.pumpAndSettle();

        // checks if API credentials and auth state updated, and MyApp loaded
        expect(mockApi.username, equals('test_user'));
        expect(mockApi.password, equals('test_password'));
        expect(mockApi.loggedIn, isTrue);
        expect(find.byType(MyApp), findsOneWidget);
      },
    );

    testWidgets(
      'The app renders logged-in view and logs out when Log Out button is tapped',
      (WidgetTester tester) async {
        final mockApi = MockAPI(fakeStatusCode: 200);
        mockApi.loggedIn = true;
        Get.put<API>(mockApi);

        await tester.pumpWidget(const MaterialApp(home: LoginPage()));

        // checks if message renders instead of the form
        expect(find.text('You are currently logged in!'), findsOneWidget);
        expect(find.text('Log Out'), findsOneWidget);
        expect(find.text('Welcome.'), findsNothing);

        await tester.tap(find.text('Log Out'));
        await tester.pumpAndSettle();

        expect(mockApi.loggedIn, isFalse);
        expect(find.text('Welcome.'), findsOneWidget);
        expect(find.text('You are currently logged in!'), findsNothing);
      },
    );

    testWidgets('The app displays HTTP ERROR when login fails', (
      WidgetTester tester,
    ) async {
      final mockApi = MockAPI(fakeStatusCode: 500);
      mockApi.loggedIn = false;
      Get.put<API>(mockApi);

      await tester.pumpWidget(const MaterialApp(home: LoginPage()));

      await tester.tap(find.text('submit'));
      await tester.pumpAndSettle();

      // user stays logged out and sees the error
      expect(mockApi.loggedIn, isFalse);
      expect(find.text('HTTP ERROR: 500'), findsOneWidget);
    });
  });
}
