import 'package:json_annotation/json_annotation.dart';

/// Convert [DateTime] to Unix timestamp (milliseconds)
class DateTimeConverter implements JsonConverter<DateTime, int> {
  /// Creates instance
  const DateTimeConverter();
  @override
  DateTime fromJson(int json) => DateTime.fromMillisecondsSinceEpoch(json);

  @override
  int toJson(DateTime object) => object.millisecondsSinceEpoch;
}
