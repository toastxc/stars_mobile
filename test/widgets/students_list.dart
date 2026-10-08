import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:provider/provider.dart';
import 'package:stars_mobile/api/api.dart';
import 'package:stars_mobile/main.dart';

void main() {
  setUp(() async {
    var api = API(
      "http://localhost:8000/api/v1",
      "test@example.com",
      "Password1",
    );
    api.login();

    Get.put<API>(api);
  });

  testWidgets('renders assigned students', (WidgetTester tester) async {
    final api = Get.find<API>();

    // ID chosen at random?
    var students = await api.studentIndex();

    // await tester.pumpWidget(
    //   ChangeNotifierProvider(
    //     //
    //   ),
    // );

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
