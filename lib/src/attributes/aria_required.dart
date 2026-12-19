part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-required` attribute value.
///
/// [🇹🇷] HTML `aria-required` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-required` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaRequired: HtmlAriaRequired.falseValue)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaRequired extends HtmlAttributeValue {
  const HtmlAriaRequired._(super.value) : super._();
  static const falseValue = HtmlAriaRequired._("false");
  static const trueValue = HtmlAriaRequired._("true");
  factory HtmlAriaRequired.fromBool(bool value) =>
      value ? trueValue : falseValue;
}
