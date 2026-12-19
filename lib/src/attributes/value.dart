part of '../attributes.dart';

/// [🇬🇧] Typed HTML `value` attribute value.
///
/// [🇹🇷] HTML `value` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `value` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(value: HtmlValue("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlValue extends HtmlAttributeValue {
  const HtmlValue(String super.value) : super._();
  factory HtmlValue.number(num value) =>
      HtmlValue(_htmlNumber(value).toString());
  factory HtmlValue.date(DateTime value) => HtmlValue(_htmlDate(value));
}
