part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-modal` attribute value.
///
/// [🇹🇷] HTML `aria-modal` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-modal` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaModal: HtmlAriaModal.falseValue)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaModal extends HtmlAttributeValue {
  const HtmlAriaModal._(super.value) : super._();
  static const falseValue = HtmlAriaModal._("false");
  static const trueValue = HtmlAriaModal._("true");
  factory HtmlAriaModal.fromBool(bool value) => value ? trueValue : falseValue;
}
