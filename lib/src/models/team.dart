part of '../../models.dart';

/// Team
class Team implements Model {
  /// Team ID.
  final String $id;

  /// Team creation date in ISO 8601 format.
  final String $createdAt;

  /// Team update date in ISO 8601 format.
  final String $updatedAt;

  /// Team name.
  final String name;

  /// Total number of team members.
  final int total;

  /// Team preferences as a key-value object
  final Preferences prefs;

  /// Whether members on the team&#039;s verified domains must reach it through single sign-on. Owners are exempt and can always sign in with any method.
  final bool ssoRequired;

  /// How long a single sign-on session reaches the team, in seconds, before the member has to sign in through single sign-on again. Applies while `ssoRequired` is true. 0 means no limit.
  final int ssoDuration;

  Team({
    required this.$id,
    required this.$createdAt,
    required this.$updatedAt,
    required this.name,
    required this.total,
    required this.prefs,
    required this.ssoRequired,
    required this.ssoDuration,
  });
  factory Team.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      '\$id': "",
      '\$createdAt': "",
      '\$updatedAt': "",
      'name': "",
      'total': 0,
      'ssoRequired': false,
      'ssoDuration': 0,
      ...map,
    };

    return Team(
      $id: map['\$id'].toString(),
      $createdAt: map['\$createdAt'].toString(),
      $updatedAt: map['\$updatedAt'].toString(),
      name: map['name'].toString(),
      total: map['total'],
      prefs: Preferences.fromMap(
        map['prefs'] ?? <String, dynamic>{},
      ),
      ssoRequired: map['ssoRequired'],
      ssoDuration: map['ssoDuration'],
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "\$id": $id,
      "\$createdAt": $createdAt,
      "\$updatedAt": $updatedAt,
      "name": name,
      "total": total,
      "prefs": prefs.toMap(),
      "ssoRequired": ssoRequired,
      "ssoDuration": ssoDuration,
    };
  }
}
