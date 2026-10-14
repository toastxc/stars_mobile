import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:stars_mobile/api/api.dart';
import 'package:stars_mobile/views/student_list.dart';
import '../mockAPI.dart';

void main() {
  tearDown(() {
    Get.reset();
  });

  testWidgets('renders assigned students', (WidgetTester tester) async {
    Get.put<API>(MockAPI(fakeStatusCode: 200));

    await tester.pumpWidget(const MaterialApp(home: StudentList()));
    await tester.pumpAndSettle();

    // verify the students render on the screen
    expect(find.text('given1'), findsOneWidget);
    expect(find.text('given2'), findsOneWidget);
    expect(find.byType(ListTile), findsNWidgets(2));

    // taps a student
    await tester.tap(find.text('given1'));
    await tester.pumpAndSettle();

    // verify it leaves the current screen
    expect(find.byType(StudentList), findsNothing);
  });

  testWidgets('handles API failure', (WidgetTester tester) async {
    Get.put<API>(MockAPI(fakeStatusCode: 500));

    await tester.pumpWidget(const MaterialApp(home: StudentList()));
    await tester.pumpAndSettle();

    // verifies the app displays an error instead of crashing
    expect(find.textContaining('Failed to load'), findsOneWidget);
    expect(find.text('given1'), findsNothing);
  });
}
