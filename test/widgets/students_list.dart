import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:stars_mobile/main.dart';

void main() {
  setUp(() async {
    final mockDataSource = await MockDataSource.createAsync();
    Get.put<MockDataSource>(mockDataSource);
  });

  testWidgets('renders assigned students', (WidgetTester tester) async {
    final database = Get.find<MockDataSource>();

    await database.addStudent(
      Student(id: '1', givenName: 'student', familyName: '1'),
    );
    await database.addStudent(
      Student(id: '2', givenName: 'student', familyName: '2'),
    );

    await tester.pumpWidget(
      ChangeNotifierProvider(
        //
      ),
    );

    await tester.pumpAndSettle();

    // verify the students render on the screen
    expect(find.text('student 1'), findsOneWidget);
    expect(find.text('student 2'), findsOneWidget);

    // taps a student
    await tester.tap(find.text('student 1'));
    await tester.pumpAndSettle();

    // verify it leaves the current screen ??
  });
}
