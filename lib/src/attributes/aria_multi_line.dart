part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-multi-line` attribute value.
///
/// [🇹🇷] HTML `aria-multi-line` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-multi-line` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaMultiLine: HtmlAriaMultiLine.falseValue)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaMultiLine extends HtmlAttributeValue {
  const HtmlAriaMultiLine._(super.value) : super._();
  static const falseValue = HtmlAriaMultiLine._("false");
  static const trueValue = HtmlAriaMultiLine._("true");
  factory HtmlAriaMultiLine.fromBool(bool value) =>
      value ? trueValue : falseValue;
}
