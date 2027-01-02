import 'package:appwrite/models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('SsoSignInProvider', () {
    test('model', () {
      final model = SsoSignInProvider(
        $id: "5e5ea5c16897e",
        name: "Okta",
      );

      final map = model.toMap();
      final result = SsoSignInProvider.fromMap(map);

      expect(result.$id, "5e5ea5c16897e");
      expect(result.name, "Okta");
    });
  });
}
