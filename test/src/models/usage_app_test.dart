import 'package:appwrite/models.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('UsageApp', () {
    test('model', () {
      final model = UsageApp(
        range: "30d",
        installationsTotal: 0,
        usersTotal: 0,
        installations: [],
        users: [],
      );

      final map = model.toMap();
      final result = UsageApp.fromMap(map);

      expect(result.range, "30d");
      expect(result.installationsTotal, 0);
      expect(result.usersTotal, 0);
      expect(result.installations, []);
      expect(result.users, []);
    });
  });
}
