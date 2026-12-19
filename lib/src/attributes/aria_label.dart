part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-label` attribute value.
///
/// [🇹🇷] HTML `aria-label` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-label` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaLabel: HtmlAriaLabel("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaLabel extends HtmlAttributeValue {
  const HtmlAriaLabel(String super.value) : super._();
}
