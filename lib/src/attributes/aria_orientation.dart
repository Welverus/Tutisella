part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-orientation` attribute value.
///
/// [🇹🇷] HTML `aria-orientation` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-orientation` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaOrientation: HtmlAriaOrientation.horizontal)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaOrientation extends HtmlAttributeValue {
  const HtmlAriaOrientation._(super.value) : super._();
  static const horizontal = HtmlAriaOrientation._("horizontal");
  static const undefined = HtmlAriaOrientation._("undefined");
  static const vertical = HtmlAriaOrientation._("vertical");
}
