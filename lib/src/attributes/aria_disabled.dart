part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-disabled` attribute value.
///
/// [🇹🇷] HTML `aria-disabled` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-disabled` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaDisabled: HtmlAriaDisabled.falseValue)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaDisabled extends HtmlAttributeValue {
  const HtmlAriaDisabled._(super.value) : super._();
  static const falseValue = HtmlAriaDisabled._("false");
  static const trueValue = HtmlAriaDisabled._("true");
  factory HtmlAriaDisabled.fromBool(bool value) =>
      value ? trueValue : falseValue;
}
