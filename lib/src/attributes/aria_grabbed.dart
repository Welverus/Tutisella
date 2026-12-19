part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-grabbed` attribute value.
///
/// [🇹🇷] HTML `aria-grabbed` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-grabbed` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaGrabbed: HtmlAriaGrabbed.falseValue)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaGrabbed extends HtmlAttributeValue {
  const HtmlAriaGrabbed._(super.value) : super._();
  static const falseValue = HtmlAriaGrabbed._("false");
  static const trueValue = HtmlAriaGrabbed._("true");
  static const undefined = HtmlAriaGrabbed._("undefined");
  factory HtmlAriaGrabbed.fromBool(bool value) =>
      value ? trueValue : falseValue;
}
