part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-description` attribute value.
///
/// [🇹🇷] HTML `aria-description` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-description` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaDescription: HtmlAriaDescription("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaDescription extends HtmlAttributeValue {
  const HtmlAriaDescription(String super.value) : super._();
}
