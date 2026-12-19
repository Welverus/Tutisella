part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-pressed` attribute value.
///
/// [🇹🇷] HTML `aria-pressed` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-pressed` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaPressed: HtmlAriaPressed.falseValue)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaPressed extends HtmlAttributeValue {
  const HtmlAriaPressed._(super.value) : super._();
  static const falseValue = HtmlAriaPressed._("false");
  static const mixed = HtmlAriaPressed._("mixed");
  static const trueValue = HtmlAriaPressed._("true");
  static const undefined = HtmlAriaPressed._("undefined");
  factory HtmlAriaPressed.fromBool(bool value) =>
      value ? trueValue : falseValue;
}
