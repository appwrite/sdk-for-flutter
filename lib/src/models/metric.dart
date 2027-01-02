part of '../../models.dart';

/// Metric
class Metric implements Model {
  /// The value of this metric at the timestamp.
  final int value;

  /// The date at which this metric was aggregated in ISO 8601 format.
  final String date;

  Metric({
    required this.value,
    required this.date,
  });
  factory Metric.fromMap(
    Map<String, dynamic> map,
  ) {
    map = {
      'value': -1,
      'date': "",
      ...map,
    };

    return Metric(
      value: map['value'],
      date: map['date'].toString(),
    );
  }

  @override
  Map<String, dynamic> toMap() {
    return {
      "value": value,
      "date": date,
    };
  }
}
