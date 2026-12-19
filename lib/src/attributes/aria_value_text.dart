part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-value-text` attribute value.
///
/// [🇹🇷] HTML `aria-value-text` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-value-text` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaValueText: HtmlAriaValueText("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaValueText extends HtmlAttributeValue {
  const HtmlAriaValueText(String super.value) : super._();
}
