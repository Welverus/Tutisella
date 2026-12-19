part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-placeholder` attribute value.
///
/// [🇹🇷] HTML `aria-placeholder` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-placeholder` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaPlaceholder: HtmlAriaPlaceholder("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaPlaceholder extends HtmlAttributeValue {
  const HtmlAriaPlaceholder(String super.value) : super._();
}
