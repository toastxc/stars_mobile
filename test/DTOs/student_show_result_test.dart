import 'package:flutter_test/flutter_test.dart';
import 'package:stars_mobile/api/student/show.dart';

void main() {
  group('StudentShowResult DTO Tests', () {
    final Map<String, dynamic> mockJson = {
      'student': {'given_name': 'Work', 'family_name': 'Please', 'id': 42},
      'notes': [
        {
          'student_id': 42,
          'lecturer_id': 7,
          'content': 'Student is trying...',
          'id': 1,
        },
      ],
    };

    test('fromJson converts JSON maps to Student and Notes objects', () {
      final result = StudentShowResult.fromJson(mockJson);

      // Arrays initialized properly
      expect(result.student, isNotNull);
      expect(result.notes, isNotNull);
      expect(result.notes!.length, 1);

      // Student object mapped correctly
      final student = result.student!;
      expect(student.givenName, 'Work');
      expect(student.familyName, 'Please');
      expect(student.id, 42);

      // Notes object mapped correctly
      final note = result.notes!.first;
      expect(note.studentId, 42);
      expect(note.lecturerId, 7);
      expect(note.content, 'Student is trying...');
      expect(note.id, 1);
    });

    test('toJson converts Student and Notes objects back to Maps', () {
      final object = StudentShowResult.fromJson(mockJson);

      final outputMap = object.toJson();

      // checks if  map outputs match snake_case JSON
      expect(outputMap['student']['given_name'], 'Work');
      expect(outputMap['student']['id'], 42);

      expect(outputMap['notes'][0]['student_id'], 42);
      expect(outputMap['notes'][0]['content'], 'Student is trying...');
    });

    test('fromJson handles null values safely', () {
      // simulate an API response where the student has no notes
      final Map<String, dynamic> emptyJson = {
        'student': {'given_name': 'John', 'family_name': 'Smith', 'id': 42},
        // 'notes' is missing
      };

      final result = StudentShowResult.fromJson(emptyJson);

      expect(result.student, isNotNull);
      expect(result.notes, isNull);
    });
  });
}
