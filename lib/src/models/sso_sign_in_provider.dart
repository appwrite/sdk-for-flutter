part of '../../models.dart';

/// SSOSignInProvider
class SsoSignInProvider implements Model {
  /// Identity provider ID, passed to `account.createSSOSession`.
  final String $id;

  /// Name of the identity provider, shown on the sign-in page.
  final String name;

  SsoSignInProvider({
    required this.$id,
    required this.name,
  });
  factory SsoSignInProvider.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      '\$id': "",
      'name': "",
      ...map,
    };

    return SsoSignInProvider(
      $id: map['\$id'].toString(),
      name: map['name'].toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "\$id": $id,
      "name": name,
    };
  }
}
