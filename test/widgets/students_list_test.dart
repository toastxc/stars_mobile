import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:stars_mobile/api/api.dart';
import 'package:stars_mobile/views/student_list.dart';
import '../mockAPI.dart';

void main() {
  group('Student_List Widget Tests', () {
    tearDown(() {
      Get.reset();
    });

    testWidgets('The app renders assigned students', (
      WidgetTester tester,
    ) async {
      Get.put<API>(MockAPI(fakeStatusCode: 200));

      await tester.pumpWidget(const MaterialApp(home: StudentList()));
      await tester.pumpAndSettle();

      // verify the students render on the screen
      expect(find.textContaining('given1'), findsOneWidget);
      expect(find.textContaining('given2'), findsOneWidget);
      expect(find.byType(ListTile), findsNWidgets(2));

      // taps a student
      await tester.tap(find.textContaining('given1'));
      await tester.pumpAndSettle();

      // verify it leaves the current screen
      expect(find.byType(StudentList), findsNothing);
    });

    testWidgets('The app handles API failure', (WidgetTester tester) async {
      Get.put<API>(MockAPI(fakeStatusCode: 500));

      await tester.pumpWidget(const MaterialApp(home: StudentList()));
      await tester.pumpAndSettle();

      final exception = tester.takeException();
      expect(exception, isException);
      expect(
        exception.toString(),
        contains('Failed to load student data: 500'),
      );
    });

    testWidgets('The search bar filters students by name or ID', (
      WidgetTester tester,
    ) async {
      Get.put<API>(MockAPI(fakeStatusCode: 200));

      await tester.pumpWidget(const MaterialApp(home: StudentList()));
      await tester.pumpAndSettle();

      // type 'given1' into the TextField _searchandfilter
      await tester.enterText(find.byType(TextField), 'given1');
      await tester.pumpAndSettle();

      // use 'Name: given1' so it doesn't count the 'given1' inside the TextField
      expect(find.textContaining('Name: given1'), findsOneWidget);
      expect(find.textContaining('Name: given2'), findsNothing);
      expect(find.byType(ListTile), findsOneWidget);
    });

    testWidgets('The sort menu sorts the student list correctly', (
      WidgetTester tester,
    ) async {
      Get.put<API>(MockAPI(fakeStatusCode: 200));

      await tester.pumpWidget(const MaterialApp(home: StudentList()));
      await tester.pumpAndSettle();

      await tester.tap(find.byType(PopupMenuButton<String>));
      await tester.pumpAndSettle();

      // choose Z-A sorting by given name
      await tester.tap(find.text('Sort by given name (Z-A)'));
      await tester.pumpAndSettle();

      // get all student name Text widgets
      final textWidgets = tester
          .widgetList<Text>(find.textContaining('Name: '))
          .toList();

      // checks if 'given2' comes before 'given1'
      expect(textWidgets[0].data, contains('given2'));
      expect(textWidgets[1].data, contains('given1'));
    });
  });
}
