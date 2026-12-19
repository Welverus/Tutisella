part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-atomic` attribute value.
///
/// [🇹🇷] HTML `aria-atomic` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-atomic` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaAtomic: HtmlAriaAtomic.falseValue)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaAtomic extends HtmlAttributeValue {
  const HtmlAriaAtomic._(super.value) : super._();
  static const falseValue = HtmlAriaAtomic._("false");
  static const trueValue = HtmlAriaAtomic._("true");
  factory HtmlAriaAtomic.fromBool(bool value) => value ? trueValue : falseValue;
}
