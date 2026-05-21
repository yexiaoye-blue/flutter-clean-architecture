import 'dart:ui' show Locale, PlatformDispatcher;

import 'package:json_annotation/json_annotation.dart';

/// Convert Locale to String
class LocaleConverter implements JsonConverter<Locale, String> {
  /// Creates [LocaleConverter] for convert Locale
  const LocaleConverter();
  @override
  Locale fromJson(String json) {
    if (json.isEmpty) return PlatformDispatcher.instance.locale;

    final parts = json.split('-');
    return Locale.fromSubtags(
      languageCode: parts.first,
      scriptCode: parts.length > 2 ? parts[1] : null,
      countryCode: parts.last != parts.first ? parts.last : null,
    );
  }

  @override
  String toJson(Locale object) => object.toLanguageTag();
}
