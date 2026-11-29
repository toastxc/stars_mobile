import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:stars_mobile/api/api.dart';
import 'package:stars_mobile/views/note_list/lib.dart';
import 'package:stars_mobile/views/student_list.dart';
import '../mock_api.dart';

void main() {
  tearDown(() {
    Get.reset();
  });

  testWidgets('Only renders assigned students', (WidgetTester tester) async {
    Get.put<API>(MockAPI(fakeStatusCode: 200));

    await tester.pumpWidget(const MaterialApp(home: StudentList()));
    await tester.pumpAndSettle();

    // verify the students render on the screen
    expect(find.byType(ListTile), findsNWidgets(4));

    expect(find.textContaining('Given1'), findsOneWidget);
    expect(find.textContaining('Given2'), findsOneWidget);
    expect(find.textContaining('Given3'), findsOneWidget);
    expect(find.textContaining('Given4'), findsOneWidget);

    expect(find.textContaining('Low attendance'), findsOneWidget);
  });

  testWidgets(
    'Renders assigned students and redirects to notes list upon user interaction',
    (WidgetTester tester) async {
      Get.put<API>(MockAPI(fakeStatusCode: 200));

      await tester.pumpWidget(const MaterialApp(home: StudentList()));
      await tester.pumpAndSettle();

      // verify the students render on the screen
      expect(find.byType(ListTile), findsNWidgets(4));
      expect(find.textContaining('Given1'), findsOneWidget);
      expect(find.textContaining('Given2'), findsOneWidget);
      expect(find.textContaining('Given3'), findsOneWidget);
      expect(find.textContaining('Given4'), findsOneWidget);

      // verfiy that student tags appear on screen
      expect(find.textContaining('Low attendance'), findsOneWidget);

      // taps a student
      await tester.tap(find.textContaining('Given1'));
      await tester.pumpAndSettle();

      // verify it leaves the current screen
      expect(find.byType(StudentList), findsNothing);
      expect(find.byType(NoteList), findsOneWidget);
    },
  );

  testWidgets('Lecturers can search for students in list', (
    WidgetTester tester,
  ) async {
    Get.put<API>(MockAPI(fakeStatusCode: 200));

    await tester.pumpWidget(MaterialApp(home: StudentList()));
    await tester.pumpAndSettle();

    // verify the students render on the screen
    expect(find.byType(ListTile), findsNWidgets(4));
    expect(find.textContaining('Given1'), findsOneWidget);
    expect(find.textContaining('Given2'), findsOneWidget);
    expect(find.textContaining('Given3'), findsOneWidget);
    expect(find.textContaining('Given4'), findsOneWidget);

    // verfiy that student tags appear on screen
    expect(find.textContaining('Low attendance'), findsOneWidget);

    // tests partial search
    await tester.enterText(find.byType(TextField), 'G');
    await tester.pumpAndSettle();

    expect(find.textContaining('Given'), findsNWidgets(4));

    // tests full search + filter
    await tester.enterText(find.byType(TextField), 'Given2');
    await tester.pumpAndSettle();

    expect(find.text('Given2'), findsOneWidget);
  });

  testWidgets('Lecturers can sort students in list (Given name A-Z)', (
    WidgetTester tester,
  ) async {
    Get.put<API>(MockAPI(fakeStatusCode: 200));

    await tester.pumpWidget(const MaterialApp(home: StudentList()));
    await tester.pumpAndSettle();

    // verify the students render on the screen
    expect(find.byType(ListTile), findsNWidgets(4));
    expect(find.textContaining('Given1'), findsOneWidget);
    expect(find.textContaining('Given2'), findsOneWidget);
    expect(find.textContaining('Given3'), findsOneWidget);
    expect(find.textContaining('Given4'), findsOneWidget);

    // verfiy that student tags appear on screen
    expect(find.textContaining('Low attendance'), findsOneWidget);
    await tester.pumpAndSettle();

    // Show sort menu
    await tester.tap(find.byType(PopupMenuButton<String>));
    await tester.pumpAndSettle();

    expect(find.text('Sort by given name (A-Z)'), findsOneWidget);
    expect(find.text('Sort by given name (Z-A)'), findsOneWidget);
    expect(find.text('Sort by family name (A-Z)'), findsOneWidget);
    expect(find.text('Sort by family name (Z-A)'), findsOneWidget);
    expect(find.text('Sort by Id (Ascending)'), findsOneWidget);
    expect(find.text('Sort by Id (Descending)'), findsOneWidget);

    // Sort given name A-Z
    await tester.tap(find.text('Sort by given name (A-Z)'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Given1'), findsOneWidget);
  });

  testWidgets('Lecturers can sort students in list (Given name Z-A)', (
    WidgetTester tester,
  ) async {
    Get.put<API>(MockAPI(fakeStatusCode: 200));

    await tester.pumpWidget(const MaterialApp(home: StudentList()));
    await tester.pumpAndSettle();

    // verify the students render on the screen
    expect(find.byType(ListTile), findsNWidgets(4));
    expect(find.textContaining('Given1'), findsOneWidget);
    expect(find.textContaining('Given2'), findsOneWidget);
    expect(find.textContaining('Given3'), findsOneWidget);
    expect(find.textContaining('Given4'), findsOneWidget);

    // verfiy that student tags appear on screen
    expect(find.textContaining('Low attendance'), findsOneWidget);
    await tester.pumpAndSettle();

    // Show sort menu
    await tester.tap(find.byType(PopupMenuButton<String>));
    await tester.pumpAndSettle();

    expect(find.text('Sort by given name (Z-A)'), findsOneWidget);

    // Sort given name A-Z
    await tester.tap(find.text('Sort by given name (Z-A)'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Given2'), findsOneWidget);
  });

  testWidgets('Lecturers can sort students in list (Family name A-Z)', (
    WidgetTester tester,
  ) async {
    Get.put<API>(MockAPI(fakeStatusCode: 200));

    await tester.pumpWidget(const MaterialApp(home: StudentList()));
    await tester.pumpAndSettle();

    // verify the students render on the screen
    expect(find.byType(ListTile), findsNWidgets(4));
    expect(find.textContaining('Given1'), findsOneWidget);
    expect(find.textContaining('Given2'), findsOneWidget);
    expect(find.textContaining('Given3'), findsOneWidget);
    expect(find.textContaining('Given4'), findsOneWidget);

    // verfiy that student tags appear on screen
    expect(find.textContaining('Low attendance'), findsOneWidget);
    await tester.pumpAndSettle();

    // Show sort menu
    await tester.tap(find.byType(PopupMenuButton<String>));
    await tester.pumpAndSettle();

    expect(find.text('Sort by family name (A-Z)'), findsOneWidget);

    // Sort given name A-Z
    await tester.tap(find.text('Sort by family name (A-Z)'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Family1'), findsOneWidget);
  });

  testWidgets('Lecturers can sort students in list (Family name Z-A)', (
    WidgetTester tester,
  ) async {
    Get.put<API>(MockAPI(fakeStatusCode: 200));

    await tester.pumpWidget(const MaterialApp(home: StudentList()));
    await tester.pumpAndSettle();

    // verify the students render on the screen
    expect(find.byType(ListTile), findsNWidgets(4));
    expect(find.textContaining('Given1'), findsOneWidget);
    expect(find.textContaining('Given2'), findsOneWidget);
    expect(find.textContaining('Given3'), findsOneWidget);
    expect(find.textContaining('Given4'), findsOneWidget);

    // verfiy that student tags appear on screen
    expect(find.textContaining('Low attendance'), findsOneWidget);
    await tester.pumpAndSettle();

    // Show sort menu
    await tester.tap(find.byType(PopupMenuButton<String>));
    await tester.pumpAndSettle();

    expect(find.text('Sort by family name (Z-A)'), findsOneWidget);

    // Sort given name A-Z
    await tester.tap(find.text('Sort by family name (Z-A)'));
    await tester.pumpAndSettle();

    expect(find.textContaining('Family2'), findsOneWidget);
  });

  testWidgets('Lecturers can sort students in list (Sort ID ascending)', (
    WidgetTester tester,
  ) async {
    Get.put<API>(MockAPI(fakeStatusCode: 200));

    await tester.pumpWidget(const MaterialApp(home: StudentList()));
    await tester.pumpAndSettle();

    // verify the students render on the screen
    expect(find.byType(ListTile), findsNWidgets(4));
    expect(find.textContaining('Given1'), findsOneWidget);
    expect(find.textContaining('Given2'), findsOneWidget);
    expect(find.textContaining('Given3'), findsOneWidget);
    expect(find.textContaining('Given4'), findsOneWidget);

    // verfiy that student tags appear on screen
    expect(find.textContaining('Low attendance'), findsOneWidget);
    await tester.pumpAndSettle();

    // Show sort menu
    await tester.tap(find.byType(PopupMenuButton<String>));
    await tester.pumpAndSettle();

    expect(find.text('Sort by Id (Ascending)'), findsOneWidget);

    // Sort given name A-Z
    await tester.tap(find.text('Sort by Id (Ascending)'));
    await tester.pumpAndSettle();

    expect(find.textContaining('(1)'), findsOneWidget);
  });

  testWidgets('Lecturers can sort students in list (Sort ID ascending)', (
    WidgetTester tester,
  ) async {
    Get.put<API>(MockAPI(fakeStatusCode: 200));

    await tester.pumpWidget(const MaterialApp(home: StudentList()));
    await tester.pumpAndSettle();

    // verify the students render on the screen
    expect(find.byType(ListTile), findsNWidgets(4));
    expect(find.textContaining('Given1'), findsOneWidget);
    expect(find.textContaining('Given2'), findsOneWidget);
    expect(find.textContaining('Given3'), findsOneWidget);
    expect(find.textContaining('Given4'), findsOneWidget);

    // verfiy that student tags appear on screen
    expect(find.textContaining('Low attendance'), findsOneWidget);
    await tester.pumpAndSettle();

    // Show sort menu
    await tester.tap(find.byType(PopupMenuButton<String>));
    await tester.pumpAndSettle();

    expect(find.text('Sort by Id (Ascending)'), findsOneWidget);

    // Sort given name A-Z
    await tester.tap(find.text('Sort by Id (Descending)'));
    await tester.pumpAndSettle();

    expect(find.textContaining('(2)'), findsOneWidget);
  });

  testWidgets(
    'Lecturers can sort and filter students in list (final list test)',
    (WidgetTester tester) async {
      Get.put<API>(MockAPI(fakeStatusCode: 200));

      await tester.pumpWidget(const MaterialApp(home: StudentList()));
      await tester.pumpAndSettle();

      // verify the students render on the screen
      expect(find.byType(ListTile), findsNWidgets(4));
      expect(find.textContaining('Given1'), findsOneWidget);
      expect(find.textContaining('Given2'), findsOneWidget);
      expect(find.textContaining('Given3'), findsOneWidget);
      expect(find.textContaining('Given4'), findsOneWidget);

      // verfiy that student tags appear on screen
      expect(find.textContaining('Low attendance'), findsOneWidget);
      await tester.pumpAndSettle();

      // tests full search + filter
      await tester.enterText(find.byType(TextField), 'Given2');
      await tester.pumpAndSettle();

      expect(find.text('Given2'), findsOneWidget);

      // tests partial search
      await tester.enterText(find.byType(TextField), 'G');
      await tester.pumpAndSettle();

      expect(find.textContaining('Given'), findsNWidgets(4));

      // Show sort menu
      await tester.tap(find.byType(PopupMenuButton<String>));
      await tester.pumpAndSettle();

      expect(find.text('Sort by given name (A-Z)'), findsOneWidget);
      expect(find.text('Sort by given name (Z-A)'), findsOneWidget);
      expect(find.text('Sort by family name (A-Z)'), findsOneWidget);
      expect(find.text('Sort by family name (Z-A)'), findsOneWidget);
      expect(find.text('Sort by Id (Ascending)'), findsOneWidget);
      expect(find.text('Sort by Id (Descending)'), findsOneWidget);

      // Sort given name A-Z
      await tester.tap(find.text('Sort by given name (A-Z)'));
      await tester.pumpAndSettle();

      expect(find.textContaining('Given1'), findsOneWidget);

      // expect();
    },
  );

  testWidgets('Handles API failure', (WidgetTester tester) async {
    Get.put<API>(MockAPI(fakeStatusCode: 500));

    await tester.pumpWidget(const MaterialApp(home: StudentList()));
    await tester.pumpAndSettle();

    // verifies the app displays an error instead of crashing
    expect(find.textContaining('Failed to load'), findsOneWidget);
  });
}
