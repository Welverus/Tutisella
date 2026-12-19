part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-controls` attribute value.
///
/// [🇹🇷] HTML `aria-controls` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-controls` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaControls: HtmlAriaControls("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaControls extends HtmlAttributeValue {
  const HtmlAriaControls(String super.value) : super._();
  factory HtmlAriaControls.tokens(List<String> values) =>
      HtmlAriaControls(_htmlTokens(values));
}
