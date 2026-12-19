part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-read-only` attribute value.
///
/// [🇹🇷] HTML `aria-read-only` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-read-only` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaReadOnly: HtmlAriaReadOnly.falseValue)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaReadOnly extends HtmlAttributeValue {
  const HtmlAriaReadOnly._(super.value) : super._();
  static const falseValue = HtmlAriaReadOnly._("false");
  static const trueValue = HtmlAriaReadOnly._("true");
  factory HtmlAriaReadOnly.fromBool(bool value) =>
      value ? trueValue : falseValue;
}
