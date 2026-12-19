part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-invalid` attribute value.
///
/// [🇹🇷] HTML `aria-invalid` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-invalid` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaInvalid: HtmlAriaInvalid.falseValue)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaInvalid extends HtmlAttributeValue {
  const HtmlAriaInvalid._(super.value) : super._();
  static const falseValue = HtmlAriaInvalid._("false");
  static const grammar = HtmlAriaInvalid._("grammar");
  static const spelling = HtmlAriaInvalid._("spelling");
  static const trueValue = HtmlAriaInvalid._("true");
  factory HtmlAriaInvalid.fromBool(bool value) =>
      value ? trueValue : falseValue;
}
