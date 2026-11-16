import 'package:flutter_test/flutter_test.dart';
import 'package:stars_mobile/api/api.dart';
import 'package:stars_mobile/api/lecturer/whoami.dart';

void main() {
  test('API performs Student and Note CRUD', () async {
    var api = API(
      "http://localhost:8000/api/v1",
      "test@example.com",
      "Password1",
    );
    api.login();

    // STUDENT

    // INDEX
    final indexResponse = await api.studentIndex();
    expect(indexResponse.$1, 200);
    expect(indexResponse.$2.students, isNotEmpty);

    final int targetStudentId = indexResponse.$2.students!.first.id!;

    // SHOW
    final showResponse = await api.studentShow(targetStudentId);
    expect(showResponse.$1, 200);
    expect(showResponse.$2.student!.id, targetStudentId);

    // NOTE CRUD

    // CREATE
    final createResponse = await api.noteStore(targetStudentId, 'test create');
    expect(createResponse.$1, 200);
    expect(createResponse.$2.note, isNotNull);

    final int newNoteId = createResponse.$2.note!.id!;

    // UPDATE
    final editResponse = await api.noteEdit(newNoteId, 'updated note');
    expect(editResponse.$1, 200);
    expect(editResponse.$2.note!.content, 'updated note');

    // DELETE
    final deleteResponse = await api.noteDelete(newNoteId);
    expect(deleteResponse.$1, 200);
  });

  test('User can login and API performs user-lecturer id mapping after login', () async {
    var api = API(
      "http://localhost:8000/api/v1",
      "test@example.com",
      "Password1",
    );
    api.login();

    // verifies login
    final userResponse = await WhoamiResult();
    final lecturerResult = await userResponse.id;

    expect(userResponse.id, 200);

    expect(lecturerResult, 200);

  });
}
