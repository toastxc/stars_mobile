import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:stars_mobile/api/api.dart';
import 'package:stars_mobile/views/note_list/lib.dart';

import '../mock_api.dart';

void main() {
  group('Note_List Widget Tests', () {
    tearDown(() {
      Get.reset();
    });

    testWidgets('The app renders notes and get lecturer names', (
      WidgetTester tester,
    ) async {
      final mockApi = MockAPI(fakeStatusCode: 200);
      mockApi.id = 7; // Matches the mock note's lecturerId
      Get.put<API>(mockApi);

      await tester.pumpWidget(const MaterialApp(home: NoteList(studentId: 1)));
      await tester.pumpAndSettle();

      // checks AppBar title, note content, and lecturer name appear
      expect(find.textContaining('KFC'), findsOneWidget);
      expect(find.text('Doing well'), findsOneWidget);
      expect(find.text('Hungry Jacks'), findsOneWidget);
      expect(find.byIcon(Icons.more_vert), findsOneWidget);
    });

    testWidgets(
      'The app hides edit/delete menu when a wrong lecturer logs in',
      (WidgetTester tester) async {
        final mockApi = MockAPI(fakeStatusCode: 200);
        mockApi.id = 999;
        Get.put<API>(mockApi);

        await tester.pumpWidget(
          const MaterialApp(home: NoteList(studentId: 1)),
        );
        await tester.pumpAndSettle();

        // check if the note still renders, but the menu button is hidden
        expect(find.text('Doing well'), findsOneWidget);
        expect(find.byIcon(Icons.more_vert), findsNothing);
      },
    );

    testWidgets(
      'The app opens New Note dialog (FloatingActionButton) and submits a note',
      (WidgetTester tester) async {
        final mockApi = MockAPI(fakeStatusCode: 200);
        mockApi.id = 7;
        Get.put<API>(mockApi);

        await tester.pumpWidget(
          const MaterialApp(home: NoteList(studentId: 1)),
        );
        await tester.pumpAndSettle();

        // tap the FloatingActionButton (Icons.create)
        await tester.tap(find.byIcon(Icons.create));
        await tester.pumpAndSettle();

        expect(find.text('Note'), findsOneWidget);
        expect(find.text('Reminder'), findsOneWidget);

        await tester.tap(find.text('Note'));
        await tester.pumpAndSettle();

        expect(find.text('Create'), findsOneWidget);

        await tester.tap(find.text('Create'));
        await tester.pumpAndSettle();

        expect(find.textContaining('New'), findsOneWidget);

        // enter text and tap Submit
        await tester.enterText(find.byType(TextFormField), 'Almost done');
        await tester.tap(find.text('Submit'));
        await tester.pumpAndSettle();

        expect(find.textContaining('KFC'), findsOneWidget);
      },
    );

    testWidgets(
      'The app opens New reminder dialog (FloatingActionButton) and submits a reminder',
      (WidgetTester tester) async {
        final mockApi = MockAPI(fakeStatusCode: 200);
        mockApi.id = 7;
        Get.put<API>(mockApi);

        await tester.pumpWidget(
          const MaterialApp(home: NoteList(studentId: 1)),
        );
        await tester.pumpAndSettle();

        // tap the FloatingActionButton (Icons.create)
        await tester.tap(find.byIcon(Icons.create));
        await tester.pumpAndSettle();

        expect(find.text('Note'), findsOneWidget);
        expect(find.text('Reminder'), findsOneWidget);

        await tester.tap(find.text('Reminder'));
        await tester.pumpAndSettle();

        expect(find.text('Create'), findsOneWidget);

        await tester.tap(find.text('Create'));
        await tester.pumpAndSettle();

        expect(find.textContaining('New'), findsOneWidget);

        // enter text and tap Submit
        await tester.enterText(
          find.widgetWithText(TextFormField, 'Message Title'),
          'Marking.',
        );

        await tester.enterText(
          find.widgetWithText(TextFormField, 'Message Body'),
          'Mark this students work.',
        );

        await tester.enterText(
          find.byType(InputDatePickerFormField),
          '7/7/2028',
        );
        await tester.testTextInput.receiveAction(TextInputAction.done);

        await tester.tap(find.text('Submit'));
        await tester.pumpAndSettle();

        expect(find.textContaining('KFC'), findsOneWidget);
      },
    );

    testWidgets(
      'The app opens Edit Note dialog from menu when lecturer ID is 7',
      (WidgetTester tester) async {
        final mockApi = MockAPI(fakeStatusCode: 200);
        mockApi.id = 7;
        Get.put<API>(mockApi);

        await tester.pumpWidget(
          const MaterialApp(home: NoteList(studentId: 1)),
        );
        await tester.pumpAndSettle();

        // open the menu and tap 'edit'
        await tester.tap(find.byIcon(Icons.more_vert));
        await tester.pumpAndSettle();
        await tester.tap(find.text('edit'));
        await tester.pumpAndSettle();

        expect(find.text('Edit Note'), findsOneWidget);
        await tester.enterText(find.byType(TextFormField), 'updated note');
        await tester.tap(find.text('Submit'));
        await tester.pumpAndSettle();

        expect(find.text('Edit Note'), findsNothing);
      },
    );

    testWidgets(
      'the app opens Delete Note dialog from menu and confirms deletion',
      (WidgetTester tester) async {
        final mockApi = MockAPI(fakeStatusCode: 200);
        mockApi.id = 7;
        Get.put<API>(mockApi);

        await tester.pumpWidget(
          const MaterialApp(home: NoteList(studentId: 1)),
        );
        await tester.pumpAndSettle();

        // open the menu and tap 'delete'
        await tester.tap(find.byIcon(Icons.more_vert));
        await tester.pumpAndSettle();
        await tester.tap(find.text('delete'));
        await tester.pumpAndSettle();

        // confirm deletion in the AlertDialog
        expect(find.text('Delete Note'), findsOneWidget);
        await tester.tap(find.text('Delete'));
        await tester.pumpAndSettle();

        expect(find.text('Delete Note'), findsNothing);
      },
    );
  });
}
