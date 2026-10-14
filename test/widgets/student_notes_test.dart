import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:stars_mobile/api/api.dart';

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

  testWidgets('renders notes of a specific student', (
    WidgetTester tester,
  ) async {
    final api = Get.find<API>();

    // ID chosen at random?
    var student = await api.studentShow(1);

    // await tester.pumpWidget(
    //   ChangeNotifierProvider(
    //   //
    // );

    await tester.pumpAndSettle();

    // verify the UI shows the student's name and their notes
    expect(find.text('Please Work'), findsOneWidget);
    expect(find.text('struggling with the all assessments'), findsOneWidget);
  });
}
