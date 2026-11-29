import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:stars_mobile/api/api.dart';
import 'package:stars_mobile/main.dart';
import '../mock_api.dart';

void main() {
  group('Main Tests', () {
    tearDown(() {
      Get.reset();
    });

    testWidgets('The app renders Home Title on startup', (
      WidgetTester tester,
    ) async {
      final mockApi = MockAPI(fakeStatusCode: 200);
      mockApi.loggedIn = false; // start logged out
      Get.put<API>(mockApi);

      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      expect(find.text('Log In'), findsOneWidget);
    });

    testWidgets('The app renders Drawer when user logs in', (
      WidgetTester tester,
    ) async {
      final mockApi = MockAPI(fakeStatusCode: 200);
      mockApi.loggedIn = true; // start logged in
      Get.put<API>(mockApi);

      await tester.pumpWidget(const MyApp());

      await tester.tap(find.byIcon(Icons.menu));
      await tester.pumpAndSettle();

      expect(find.text('All Students'), findsOneWidget);
      expect(find.text('Log in'), findsOneWidget);
    });

    testWidgets('The app do not render Drawer when user logs out', (
      WidgetTester tester,
    ) async {
      final mockApi = MockAPI(fakeStatusCode: 200);
      mockApi.loggedIn = false;
      Get.put<API>(mockApi);

      await tester.pumpWidget(const MyApp());
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.menu), findsNothing);
    });
  });
}
