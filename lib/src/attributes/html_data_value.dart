part of '../attributes.dart';

/// [🇬🇧] Represents custom `data-*` attribute values supporting text, numbers, booleans, and JSON.
///
/// [🇹🇷] Metin, sayı, mantıksal değer ve JSON destekleyen özel `data-*` niteliklerini temsil eder.
///
/// [🇮🇳] टेक्स्ट, संख्या, बूलियन और JSON का समर्थन करने वाले कस्टम `data-*` मानों को दर्शाता है।
///
/// Example:
/// ```dart
/// Attributes(dataAttributes: {"user": HtmlDataValue.json({"id": 1})})
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlDataValue extends HtmlAttributeValue {
  const HtmlDataValue.text(String super.value) : super._();
  HtmlDataValue.number(num value) : super._(_htmlNumber(value));
  const HtmlDataValue.boolean(bool value) : super._(value ? 'true' : 'false');
  factory HtmlDataValue.json(Object? value) =>
      HtmlDataValue.text(jsonEncode(value));
}
