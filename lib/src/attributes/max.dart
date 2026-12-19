part of '../attributes.dart';

/// [🇬🇧] Typed HTML `max` attribute value.
///
/// [🇹🇷] HTML `max` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `max` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(max: HtmlMax("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlMax extends HtmlAttributeValue {
  const HtmlMax(String super.value) : super._();
  factory HtmlMax.number(num value) => HtmlMax(_htmlNumber(value).toString());
  factory HtmlMax.date(DateTime value) => HtmlMax(_htmlDate(value));
}
