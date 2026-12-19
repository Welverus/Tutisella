part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-current` attribute value.
///
/// [🇹🇷] HTML `aria-current` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-current` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaCurrent: HtmlAriaCurrent.date)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaCurrent extends HtmlAttributeValue {
  const HtmlAriaCurrent._(super.value) : super._();
  static const date = HtmlAriaCurrent._("date");
  static const falseValue = HtmlAriaCurrent._("false");
  static const location = HtmlAriaCurrent._("location");
  static const page = HtmlAriaCurrent._("page");
  static const step = HtmlAriaCurrent._("step");
  static const time = HtmlAriaCurrent._("time");
  static const trueValue = HtmlAriaCurrent._("true");
  factory HtmlAriaCurrent.fromBool(bool value) =>
      value ? trueValue : falseValue;
}
