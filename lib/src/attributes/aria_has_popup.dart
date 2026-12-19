part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-has-popup` attribute value.
///
/// [🇹🇷] HTML `aria-has-popup` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-has-popup` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaHasPopup: HtmlAriaHasPopup.dialog)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaHasPopup extends HtmlAttributeValue {
  const HtmlAriaHasPopup._(super.value) : super._();
  static const dialog = HtmlAriaHasPopup._("dialog");
  static const falseValue = HtmlAriaHasPopup._("false");
  static const grid = HtmlAriaHasPopup._("grid");
  static const listbox = HtmlAriaHasPopup._("listbox");
  static const menu = HtmlAriaHasPopup._("menu");
  static const tree = HtmlAriaHasPopup._("tree");
  static const trueValue = HtmlAriaHasPopup._("true");
  factory HtmlAriaHasPopup.fromBool(bool value) =>
      value ? trueValue : falseValue;
}
