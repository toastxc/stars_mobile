import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:stars_mobile/api/api.dart';
import 'package:stars_mobile/views/note_list/lib.dart';
import 'package:stars_mobile/views/student_list.dart';
import '../mockAPI.dart';

void main() {
  tearDown(() {
    Get.reset();
  });

  testWidgets('Only renders assigned students', (WidgetTester tester) async {
    Get.put<API>(MockAPI(fakeStatusCode: 200));

    await tester.pumpWidget(const MaterialApp(home: StudentList()));
    await tester.pumpAndSettle();

    // verify the students render on the screen
    expect(find.byType(ListTile), findsNWidgets(2));
    
    expect(find.textContaining('given1'), findsOneWidget);
    expect(find.textContaining('given2'), findsOneWidget);

    expect(find.textContaining('Low attendance'), findsOneWidget);
  });

  testWidgets('Renders assigned students and redirects to notes list upon user interaction', (WidgetTester tester) async {
    Get.put<API>(MockAPI(fakeStatusCode: 200));

    await tester.pumpWidget(const MaterialApp(home: StudentList()));
    await tester.pumpAndSettle();

    // verify the students render on the screen
    expect(find.byType(ListTile), findsNWidgets(2));
    expect(find.textContaining('given1'), findsOneWidget);
    expect(find.textContaining('given2'), findsOneWidget);

    // verfiy that student tags appear on screen
    expect(find.textContaining('Low attendance'), findsOneWidget);

    // taps a student
    await tester.tap(find.textContaining('given1'));
    await tester.pumpAndSettle();

    // verify it leaves the current screen
    expect(find.byType(StudentList), findsNothing);
    expect(find.byType(NoteList), findsOneWidget);
  });

  testWidgets('Lecturers can search for students in list', (WidgetTester tester) async {
    Get.put<API>(MockAPI(fakeStatusCode: 200));

    await tester.pumpWidget(MaterialApp(home: StudentList()));
    await tester.pumpAndSettle();

    // verify the students render on the screen
    expect(find.byType(ListTile), findsNWidgets(2));
    expect(find.textContaining('given1'), findsOneWidget);
    expect(find.textContaining('given2'), findsOneWidget);

    // verfiy that student tags appear on screen
    expect(find.textContaining('Low attendance'), findsOneWidget);

    // expect()
  });

  testWidgets('Lecturers can sort students in list', (WidgetTester tester) async {
    Get.put<API>(MockAPI(fakeStatusCode: 200));

    await tester.pumpWidget(const MaterialApp(home: StudentList()));
    await tester.pumpAndSettle();

    // verify the students render on the screen
    expect(find.byType(ListTile), findsNWidgets(2));
    expect(find.textContaining('given1'), findsOneWidget);
    expect(find.textContaining('given2'), findsOneWidget);

    // verfiy that student tags appear on screen
    expect(find.textContaining('Low attendance'), findsOneWidget);

    // await tester.tap(find.byElementType(PopupMenuButton<String>(itemBuilder: ,)));
    await tester.pumpAndSettle();

    expect(find.textContaining('Sort by given name (A-Z)'), findsOneWidget);
    expect(find.textContaining('Sort by given name (Z-A)'), findsOneWidget);
    expect(find.textContaining('Sort by family name (A-Z)'), findsOneWidget);
    expect(find.textContaining('Sort by family name (Z-A)'), findsOneWidget);
    expect(find.textContaining('Sort by Id (Ascending)'), findsOneWidget);
    expect(find.textContaining('Sort by Id (Descending)'), findsOneWidget);

    // expect();
  });

   testWidgets('Lecturers can sort students in list', (WidgetTester tester) async {
    Get.put<API>(MockAPI(fakeStatusCode: 200));

    await tester.pumpWidget(const MaterialApp(home: StudentList()));
    await tester.pumpAndSettle();

    // verify the students render on the screen
    expect(find.byType(ListTile), findsNWidgets(2));
    expect(find.textContaining('given1'), findsOneWidget);
    expect(find.textContaining('given2'), findsOneWidget);

    // verfiy that student tags appear on screen
    expect(find.textContaining('Low attendance'), findsOneWidget);

    // await tester.tap(find.byElementType(PopupMenuButton<String>(itemBuilder: ,)));
    await tester.pumpAndSettle();

    expect(find.textContaining('Sort by given name (A-Z)'), findsOneWidget);
    expect(find.textContaining('Sort by given name (Z-A)'), findsOneWidget);
    expect(find.textContaining('Sort by family name (A-Z)'), findsOneWidget);
    expect(find.textContaining('Sort by family name (Z-A)'), findsOneWidget);
    expect(find.textContaining('Sort by Id (Ascending)'), findsOneWidget);
    expect(find.textContaining('Sort by Id (Descending)'), findsOneWidget);

    // expect();
  }); 

  testWidgets('Handles API failure', (WidgetTester tester) async {
    Get.put<API>(MockAPI(fakeStatusCode: 500));

    await tester.pumpWidget(const MaterialApp(home: StudentList()));
    await tester.pumpAndSettle();

    // verifies the app displays an error instead of crashing
    expect(find.textContaining('Failed to load'), findsOneWidget);
  });
}
