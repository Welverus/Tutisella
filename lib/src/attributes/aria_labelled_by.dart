part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-labelled-by` attribute value.
///
/// [🇹🇷] HTML `aria-labelled-by` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-labelled-by` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaLabelledBy: HtmlAriaLabelledBy("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaLabelledBy extends HtmlAttributeValue {
  const HtmlAriaLabelledBy(String super.value) : super._();
  factory HtmlAriaLabelledBy.tokens(List<String> values) =>
      HtmlAriaLabelledBy(_htmlTokens(values));
}
