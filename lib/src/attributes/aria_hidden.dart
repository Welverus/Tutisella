part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-hidden` attribute value.
///
/// [🇹🇷] HTML `aria-hidden` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-hidden` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaHidden: HtmlAriaHidden.falseValue)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaHidden extends HtmlAttributeValue {
  const HtmlAriaHidden._(super.value) : super._();
  static const falseValue = HtmlAriaHidden._("false");
  static const trueValue = HtmlAriaHidden._("true");
  factory HtmlAriaHidden.fromBool(bool value) => value ? trueValue : falseValue;
}
