import 'package:flutter_test/flutter_test.dart';
import 'package:stars_mobile/api/reminder/destroy.dart';

void main() {
  group('ReminderDestroyResult DTO Tests', () {
    final Map<String, dynamic> mockJson = {
      'student': {'given_name': 'Alice', 'family_name': 'Wonderland', 'id': 99},
    };

    test('fromJson converts JSON maps to a Student object', () {
      final result = ReminderDestroyResult.fromJson(mockJson);

      // Arrays initialized properly
      expect(result.student, isNotNull);

      // Student object mapped correctly
      final student = result.student!;
      expect(student.givenName, 'Alice');
      expect(student.familyName, 'Wonderland');
      expect(student.id, 99);
    });

    test('toJson converts the Student object back to Maps', () {
      final object = ReminderDestroyResult.fromJson(mockJson);

      final outputMap = object.toJson();

      // checks if  map outputs match snake_case JSON
      expect(outputMap['student']['given_name'], 'Alice');
      expect(outputMap['student']['family_name'], 'Wonderland');
      expect(outputMap['student']['id'], 99);
    });

    test('fromJson handles null values safely', () {
      // simulate an API response where the student object is missing
      final Map<String, dynamic> emptyJson = {};

      final result = ReminderDestroyResult.fromJson(emptyJson);

      expect(result.student, isNull);
    });
  });
}
