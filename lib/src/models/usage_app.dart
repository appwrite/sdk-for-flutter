part of '../../models.dart';

/// UsageApp
class UsageApp implements Model {
  /// Time range of the usage stats.
  final String range;

  /// Current number of teams that have the application installed.
  final int installationsTotal;

  /// Current number of users who have authorized the application.
  final int usersTotal;

  /// Number of installations at the end of each period.
  final List<Metric> installations;

  /// Number of authorized users at the end of each period.
  final List<Metric> users;

  UsageApp({
    required this.range,
    required this.installationsTotal,
    required this.usersTotal,
    required this.installations,
    required this.users,
  });
  factory UsageApp.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      'range': "",
      'installationsTotal': 0,
      'usersTotal': 0,
      'installations': [],
      'users': [],
      ...map,
    };

    return UsageApp(
      range: map['range'].toString(),
      installationsTotal: map['installationsTotal'],
      usersTotal: map['usersTotal'],
      installations: List<Metric>.from(
        map['installations'].map((p) => Metric.fromMap(p)),
      ),
      users: List<Metric>.from(
        map['users'].map((p) => Metric.fromMap(p)),
      ),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "range": range,
      "installationsTotal": installationsTotal,
      "usersTotal": usersTotal,
      "installations": installations.map((p) => p.toMap()).toList(),
      "users": users.map((p) => p.toMap()).toList(),
    };
  }
}
