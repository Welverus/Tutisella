part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-multi-selectable` attribute value.
///
/// [🇹🇷] HTML `aria-multi-selectable` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-multi-selectable` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaMultiSelectable: HtmlAriaMultiSelectable.falseValue)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaMultiSelectable extends HtmlAttributeValue {
  const HtmlAriaMultiSelectable._(super.value) : super._();
  static const falseValue = HtmlAriaMultiSelectable._("false");
  static const trueValue = HtmlAriaMultiSelectable._("true");
  factory HtmlAriaMultiSelectable.fromBool(bool value) =>
      value ? trueValue : falseValue;
}
