part of '../../models.dart';

/// SSO sign-in providers list
class SsoSignInProviderList implements Model {
  /// Total number of providers that matched your query.
  final int total;

  /// List of providers.
  final List<SsoSignInProvider> providers;

  SsoSignInProviderList({
    required this.total,
    required this.providers,
  });
  factory SsoSignInProviderList.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      'total': 0,
      'providers': [],
      ...map,
    };

    return SsoSignInProviderList(
      total: map['total'],
      providers: List<SsoSignInProvider>.from(
        map['providers'].map((p) => SsoSignInProvider.fromMap(p)),
      ),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "total": total,
      "providers": providers.map((p) => p.toMap()).toList(),
    };
  }
}
