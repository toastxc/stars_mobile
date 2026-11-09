import 'package:flutter_test/flutter_test.dart';
import 'package:stars_mobile/api/lecturer/whoami.dart';

void main() {
  group('WhoamiResult DTO Tests', () {
    final Map<String, dynamic> mockJson = {'id': 666};

    test('fromJson converts JSON map to a WhoamiResult object', () {
      final result = WhoamiResult.fromJson(mockJson);

      expect(result.id, 666);
    });

    test('toJson converts the WhoamiResult object back to Maps', () {
      final object = WhoamiResult.fromJson(mockJson);

      final outputMap = object.toJson();

      // check if it maps exactly to the 'id' key
      expect(outputMap['id'], 666);
    });

    test('fromJson handles null values safely', () {
      // simulate an API response where the id is missing
      final Map<String, dynamic> emptyJson = {};

      final result = WhoamiResult.fromJson(emptyJson);

      expect(result.id, isNull);
    });
  });
}
