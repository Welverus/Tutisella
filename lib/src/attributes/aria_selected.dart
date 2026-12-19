part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-selected` attribute value.
///
/// [🇹🇷] HTML `aria-selected` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-selected` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaSelected: HtmlAriaSelected.falseValue)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaSelected extends HtmlAttributeValue {
  const HtmlAriaSelected._(super.value) : super._();
  static const falseValue = HtmlAriaSelected._("false");
  static const trueValue = HtmlAriaSelected._("true");
  static const undefined = HtmlAriaSelected._("undefined");
  factory HtmlAriaSelected.fromBool(bool value) =>
      value ? trueValue : falseValue;
}
