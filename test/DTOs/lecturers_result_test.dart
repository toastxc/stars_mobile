import 'package:flutter_test/flutter_test.dart';
import 'package:stars_mobile/api/lecturer/query.dart';

void main() {
  group('LecturersResult DTO Tests', () {
    final Map<String, dynamic> mockJson = {
      'users': [
        {'name': 'user-1', 'id': 1},
        {'name': 'user-2', 'id': 2},
      ],
    };

    test('fromJson converts JSON maps into Users objects', () {
      final result = LecturersResult.fromJson(mockJson);

      // Array initialized properly
      expect(result.users, isNotNull);
      expect(result.users!.length, 2);

      //  Users objects mapped correctly
      final firstUser = result.users!.first;
      expect(firstUser.name, 'user-1');
      expect(firstUser.id, 1);

      final secondUser = result.users!.last;
      expect(secondUser.name, 'user-2');
      expect(secondUser.id, 2);
    });

    test('toJson converts Users objects back to Maps', () {
      final object = LecturersResult.fromJson(mockJson);

      final outputMap = object.toJson();

      // check if map outputs match JSON
      expect(outputMap['users'][0]['name'], 'user-1');
      expect(outputMap['users'][0]['id'], 1);

      expect(outputMap['users'][1]['name'], 'user-2');
      expect(outputMap['users'][1]['id'], 2);
    });

    test('fromJson handles null values safely', () {
      // simulate an API response where the users array is missing
      final Map<String, dynamic> emptyJson = {};

      final result = LecturersResult.fromJson(emptyJson);

      expect(result.users, isNull);
    });
  });
}
