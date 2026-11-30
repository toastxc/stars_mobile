import 'package:flutter_test/flutter_test.dart';
import 'package:stars_mobile/api/reminder/store.dart';

void main() {
  group('ReminderStoreResult DTO Tests', () {
    final Map<String, dynamic> mockJson = {
      'reminder': {
        'student_id': 108,
        'lecturer_id': 4,
        'date_time': DateTime(2027, 12, 12).toIso8601String(),
        'reason': 'Make sure student does not fall behind.',
        'id': 25,
      },
    };

    test('fromJson converts JSON maps to a Reminder object', () {
      final result = ReminderStoreResult.fromJson(mockJson);

      // Arrays initialized properly
      expect(result.reminder, isNotNull);

      // Note object mapped correctly
      final reminder = result.reminder!;
      expect(reminder.studentId, 108);
      expect(reminder.lecturerId, 4);
      expect(reminder.dateTime, DateTime(2027, 12, 12));
      expect(reminder.reason, 'Make sure student does not fall behind.');
      expect(reminder.id, 25);
    });

    test('toJson converts the Reminder object back to Maps', () {
      final object = ReminderStoreResult.fromJson(mockJson);

      final outputMap = object.toJson();

      // checks if  map outputs match snake_case JSON
      expect(outputMap['reminder']['student_id'], 108);
      expect(outputMap['reminder']['lecturer_id'], 4);
      expect(
        outputMap['reminder']['date_time'],
        DateTime(2027, 12, 12).toIso8601String(),
      );
      expect(
        outputMap['reminder']['reason'],
        'Make sure student does not fall behind.',
      );
      expect(outputMap['reminder']['id'], 25);
    });

    test('fromJson handles null values safely', () {
      // simulate an API response where the note object is missing
      final Map<String, dynamic> emptyJson = {};

      final result = ReminderStoreResult.fromJson(emptyJson);

      expect(result.reminder, isNull);
    });
  });
}
