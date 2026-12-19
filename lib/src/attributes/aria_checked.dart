part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-checked` attribute value.
///
/// [🇹🇷] HTML `aria-checked` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-checked` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaChecked: HtmlAriaChecked.falseValue)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaChecked extends HtmlAttributeValue {
  const HtmlAriaChecked._(super.value) : super._();
  static const falseValue = HtmlAriaChecked._("false");
  static const mixed = HtmlAriaChecked._("mixed");
  static const trueValue = HtmlAriaChecked._("true");
  static const undefined = HtmlAriaChecked._("undefined");
  factory HtmlAriaChecked.fromBool(bool value) =>
      value ? trueValue : falseValue;
}
