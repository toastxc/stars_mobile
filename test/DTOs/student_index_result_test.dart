import 'package:flutter_test/flutter_test.dart';
import 'package:stars_mobile/api/student/index.dart';

void main() {
  group('StudentIndexResult DTO Tests', () {
    final Map<String, dynamic> mockJson = {
      'students': [
        {
          'given_name': 'Please',
          'family_name': 'Work',
          'id': 108,
          'tags': [1, 3],
        },
      ],
      'tags': [
        {'text': 'At Risk', 'color': '#FF0000', 'id': 1},
      ],
    };

    test('fromJson coverts JSON maps to Students and Tags objects', () {
      final result = StudentIndexResult.fromJson(mockJson);

      // Arrays initialized properly
      expect(result.students, isNotNull);
      expect(result.tags, isNotNull);
      expect(result.students!.length, 1);
      expect(result.tags!.length, 1);

      // Students object mapped correctly
      final student = result.students!.first;
      expect(student.givenName, 'Please');
      expect(student.familyName, 'Work');
      expect(student.id, 108);
      expect(student.tags, [1, 3]);

      // Tags object mapped correctly
      final tag = result.tags!.first;
      expect(tag.text, 'At Risk');
      expect(tag.color, '#FF0000');
      expect(tag.id, 1);
    });

    test('toJson converts Students and Tags objects back to Maps', () {
      final object = StudentIndexResult.fromJson(mockJson);

      final outputMap = object.toJson();

      // checks if  map outputs match snake_case JSON
      expect(outputMap['students'][0]['given_name'], 'Please');
      expect(outputMap['students'][0]['tags'], [1, 3]);

      expect(outputMap['tags'][0]['text'], 'At Risk');
      expect(outputMap['tags'][0]['color'], '#FF0000');
      expect(outputMap['tags'][0]['id'], 1);
    });
  });
}
