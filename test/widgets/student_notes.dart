import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:stars_mobile/main.dart';

void main() {
  setUp(() async {
    final mockDataSource = await MockDataSource.createAsync();
    Get.put<MockDataSource>(mockDataSource);
  });

  testWidgets('renders notes of a specific student', (WidgetTester tester) async {
    final database = Get.find<MockDataSource>();

    await database.addStudent(
      Student(id: '123', givenName: 'Please', familyName: 'Work'),
    );
    
    await database.addNote(
      Note(id: '100', studentId: '123', content: 'struggling with the all assessments'),
    );

    final testStudent = await database.getStudent('123');

    await tester.pumpWidget(
      ChangeNotifierProvider(
      //
    );
    
    await tester.pumpAndSettle();

    // verify the UI shows the student's name and their notes
    expect(find.text('Please Work'), findsOneWidget);
    expect(find.text('struggling with the all assessments'), findsOneWidget);
  });
}


