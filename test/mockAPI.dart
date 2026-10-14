import 'package:stars_mobile/api/api.dart';
import 'package:stars_mobile/api/student/index.dart';

class MockAPI extends API {
  final int fakeStatusCode;

  MockAPI({required this.fakeStatusCode})
    : super('fakeUsername', 'fakePassword', 'fakeURL');

  @override
  Future<(int, StudentIndexResult)> studentIndex() async {
    // Happy path :D
    if (fakeStatusCode == 200) {
      return (
        200,
        StudentIndexResult(
          students: [
            Students(id: 1, givenName: 'given1', familyName: 'family1'),
            Students(id: 2, givenName: 'given2', familyName: 'family2'),
          ],
          tags: [],
        ),
      );
    }
    // Sad path :(
    return (fakeStatusCode, StudentIndexResult(students: [], tags: []));
  }
}
