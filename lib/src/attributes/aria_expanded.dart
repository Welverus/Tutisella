part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-expanded` attribute value.
///
/// [🇹🇷] HTML `aria-expanded` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-expanded` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaExpanded: HtmlAriaExpanded.falseValue)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaExpanded extends HtmlAttributeValue {
  const HtmlAriaExpanded._(super.value) : super._();
  static const falseValue = HtmlAriaExpanded._("false");
  static const trueValue = HtmlAriaExpanded._("true");
  static const undefined = HtmlAriaExpanded._("undefined");
  factory HtmlAriaExpanded.fromBool(bool value) =>
      value ? trueValue : falseValue;
}
