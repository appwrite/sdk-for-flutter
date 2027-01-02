part of '../../enums.dart';

enum UsageRange {
  twentyFourHours(value: "24h"),
  thirtyDays(value: "30d"),
  ninetyDays(value: "90d");

  const UsageRange({required this.value});

  final String value;

  String toJson() => value;
}
