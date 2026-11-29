import 'package:flutter_test/flutter_test.dart';
import 'package:stars_mobile/api/reminder/edit.dart';

void main() {
  group('NoteEditBody DTO Tests', () {
    final Map<String, dynamic> mockJson = {
      'content': 'This is the updated note text',
    };

    test('fromJson converts JSON map to a NoteEditBody object', () {
      final result = ReminderEditBody.fromJson(mockJson);

      expect(result.content, 'This is the updated note text');
    });

    test('toJson converts the NoteEditBody object back to Maps', () {
      final object = ReminderEditBody.fromJson(mockJson);

      final outputMap = object.toJson();

      // checks if it maps exactly to the 'content' key
      expect(outputMap['content'], 'This is the updated note text');
    });

    test('fromJson handles null values safely', () {
      // simulate an API response where the content is missing
      final Map<String, dynamic> emptyJson = {};

      final result = ReminderEditBody.fromJson(emptyJson);

      expect(result.content, isNull);
    });
  });
}