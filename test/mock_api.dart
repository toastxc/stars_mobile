import 'package:http_auth/http_auth.dart' as http_auth;
import 'package:stars_mobile/api/api.dart';
import 'package:stars_mobile/api/lecturer/query.dart';
import 'package:stars_mobile/api/note/destroy.dart';
import 'package:stars_mobile/api/note/store.dart';
import 'package:stars_mobile/api/reminder/destroy.dart';
import 'package:stars_mobile/api/reminder/edit.dart';
import 'package:stars_mobile/api/reminder/store.dart';
import 'package:stars_mobile/api/student/index.dart';
import 'package:stars_mobile/api/student/show.dart';

class MockAPI extends API {
  final int fakeStatusCode;

  MockAPI({required this.fakeStatusCode})
    : super('fakeURL', 'fakeUsername', 'fakePassword');

  @override
  Future<http_auth.BasicAuthClient?> login() async {
    return null;
  }

  @override
  Future<(int, StudentIndexResult)> studentIndex() async {
    // Happy path :D
    if (fakeStatusCode == 200) {
      return (
        200,
        StudentIndexResult(
          students: [
            Students(
              id: 1,
              givenName: 'Given1',
              familyName: 'Family1',
              tags: [1],
            ),
            Students(
              id: 2,
              givenName: 'Given2',
              familyName: 'Family2',
              tags: [2],
            ),
            Students(
              id: 3,
              givenName: 'Given3',
              familyName: 'Family3',
              tags: [2],
            ),
            Students(id: 4, givenName: 'Given4', familyName: 'Family4'),
          ],
          tags: [
            Tags(id: 1, text: 'Low attendance', color: '#fffeee'),
            Tags(id: 2, text: 'Not paying attention', color: '#efeefe'),
          ],
        ),
      );
    }
    // Sad path :(
    return (fakeStatusCode, StudentIndexResult(students: [], tags: []));
  }

  @override
  Future<(int, StudentShowResult)> studentShow(int studentId) async {
    if (fakeStatusCode == 200) {
      return (
        200,
        StudentShowResult.fromJson({
          'student': {
            'given_name': 'KFC',
            'family_name': 'McDonalds',
            'id': studentId,
          },
          'notes': [
            {
              'student_id': studentId,
              'lecturer_id': 7,
              'content': 'Doing well',
              'id': 1,
            },
          ],
        }),
      );
    }
    return (fakeStatusCode, StudentShowResult());
  }

  @override
  Future<(int, NoteStoreResult)> noteStore(
    int studentId,
    String content,
  ) async {
    if (fakeStatusCode == 200) {
      return (
        200,
        NoteStoreResult.fromJson({
          'note': {
            'student_id': studentId,
            'lecturer_id': 99,
            'content': content,
            'id': 10,
          },
        }),
      );
    }
    return (fakeStatusCode, NoteStoreResult());
  }

  @override
  Future<(int, NoteDestroyResult)> noteDelete(int noteId) async {
    if (fakeStatusCode == 200) {
      return (
        200,
        NoteDestroyResult.fromJson({
          'note': {
            'student_id': 108,
            'lecturer_id': 4,
            'content': 'This note was deleted',
            'id': noteId,
          },
        }),
      );
    }
    return (fakeStatusCode, NoteDestroyResult());
  }

  @override
  Future<(int, NoteStoreResult)> noteEdit(int noteId, String content) async {
    if (fakeStatusCode == 200) {
      return (
        200,
        NoteStoreResult.fromJson({
          'note': {
            'student_id': 108,
            'lecturer_id': 4,
            'content': content,
            'id': noteId,
          },
        }),
      );
    }
    return (fakeStatusCode, NoteStoreResult());
  }

  @override
  Future<(int, ReminderStoreResult?)> reminderStore(
    int studentId,
    String reason,
    String iso8601string,
  ) async {
    if (fakeStatusCode == 200) {
      return (
        200,
        ReminderStoreResult.fromJson({
          'reminder': {
            'student_id': studentId,
            'lecturer_id': 99,
            'reason': reason,
            'id': 10,
          },
        }),
      );
    }
    return (fakeStatusCode, ReminderStoreResult());
  }

  @override
  Future<(int, ReminderDestroyResult)> reminderDelete(int reminderId) async {
    if (fakeStatusCode == 200) {
      return (
        200,
        ReminderDestroyResult.fromJson({
          'reminder': {
            'student_id': 108,
            'lecturer_id': 4,
            'reason': 'This note was deleted',
            'id': reminderId,
          },
        }),
      );
    }
    return (fakeStatusCode, ReminderDestroyResult());
  }

  @override
  Future<(int, ReminderStoreResult)> reminderEdit(
    int reminderId,
    String content,
  ) async {
    if (fakeStatusCode == 200) {
      return (
        200,
        ReminderStoreResult.fromJson({
          'reminder': {
            'student_id': 108,
            'lecturer_id': 4,
            'reason': content,
            'id': reminderId,
          },
        }),
      );
    }
    return (fakeStatusCode, ReminderStoreResult());
  }

  @override
  Future<(int, LecturersResult)> lecturersGet(List<int> list) async {
    if (fakeStatusCode == 200) {
      return (
        200,
        LecturersResult.fromJson({
          'users': [
            {'name': 'Hungry Jacks', 'id': list.first},
          ],
        }),
      );
    }
    return (fakeStatusCode, LecturersResult());
  }

  @override
  Future<(int, int)> whoami() async {
    if (fakeStatusCode == 200) {
      return (200, 666);
    }
    return (fakeStatusCode, 999);
  }
}
