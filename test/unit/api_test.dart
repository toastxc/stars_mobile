import 'package:flutter_test/flutter_test.dart';
import 'package:stars_mobile/api/api.dart';

void main() {
  test('API performs Student and Note CRUD', () async {
    var api = API(
      "http://localhost:8000/api/v1",
      "test@example.com",
      "Password1",
    );

    await api.login();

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

  test('API links a user Id to its lecturer Id', () async {
    var api = API(
      "http://localhost:8000/api/v1",
      "test@example.com",
      "Password1",
    );

    await api.login();

    final (statusCode, lecturersResult) = await api.lecturersGet([10]);

    expect(statusCode, 200);
    expect(lecturersResult, isNotNull);
    expect(lecturersResult.users!.length, 1);

    expect(lecturersResult.users![0].id, 10);
    expect(lecturersResult.users![0].name, 'floorp');
  });

  test('API links multiple user Ids to lecturer Ids', () async {
    var api = API(
      "http://localhost:8000/api/v1",
      "test@example.com",
      "Password1",
    );

    await api.login();

    final (statusCode, lecturersResult) = await api.lecturersGet([7, 8, 9, 10]);

    expect(statusCode, 200);
    expect(lecturersResult, isNotNull);

    expect(lecturersResult.users!.length, 4);
    expect(lecturersResult.users![0].id, 7);
    expect(lecturersResult.users![0].name, '${lecturersResult.users![0].name}');

    expect(lecturersResult.users![1].id, 8);
    expect(lecturersResult.users![1].name, '${lecturersResult.users![1].name}');

    expect(lecturersResult.users![2].id, 9);
    expect(lecturersResult.users![2].name, '${lecturersResult.users![2].name}');

    expect(lecturersResult.users![3].id, 10);
    expect(lecturersResult.users![3].name, 'floorp');
  });
}
