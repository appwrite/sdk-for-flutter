import 'package:appwrite/models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('SsoSignInProviderList', () {
    test('model', () {
      final model = SsoSignInProviderList(
        total: 5,
        providers: [],
      );

      final map = model.toMap();
      final result = SsoSignInProviderList.fromMap(map);

      expect(result.total, 5);
      expect(result.providers, []);
    });
  });
}
