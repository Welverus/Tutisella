part of '../attributes.dart';

/// [🇬🇧] Typed HTML `min` attribute value.
///
/// [🇹🇷] HTML `min` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `min` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(min: HtmlMin("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlMin extends HtmlAttributeValue {
  const HtmlMin(String super.value) : super._();
  factory HtmlMin.number(num value) => HtmlMin(_htmlNumber(value).toString());
  factory HtmlMin.date(DateTime value) => HtmlMin(_htmlDate(value));
}
