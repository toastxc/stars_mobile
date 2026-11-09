import 'package:flutter_test/flutter_test.dart';
import 'package:stars_mobile/api/note/store.dart';

void main() {
  group('NoteStoreResult DTO Tests', () {
    final Map<String, dynamic> mockJson = {
      'note': {
        'student_id': 108,
        'lecturer_id': 4,
        'content': 'Student is still trying...',
        'id': 25,
      },
    };

    test('fromJson converts JSON maps to a Note object', () {
      final result = NoteStoreResult.fromJson(mockJson);

      // Arrays initialized properly
      expect(result.note, isNotNull);

      // Note object mapped correctly
      final note = result.note!;
      expect(note.studentId, 108);
      expect(note.lecturerId, 4);
      expect(note.content, 'Student is still trying...');
      expect(note.id, 25);
    });

    test('toJson converts the Note object back to Maps', () {
      final object = NoteStoreResult.fromJson(mockJson);

      final outputMap = object.toJson();

      // checks if  map outputs match snake_case JSON
      expect(outputMap['note']['student_id'], 108);
      expect(outputMap['note']['lecturer_id'], 4);
      expect(outputMap['note']['content'], 'Student is still trying...');
      expect(outputMap['note']['id'], 25);
    });

    test('fromJson handles null values safely', () {
      // simulate an API response where the note object is missing
      final Map<String, dynamic> emptyJson = {};

      final result = NoteStoreResult.fromJson(emptyJson);

      expect(result.note, isNull);
    });
  });
}
