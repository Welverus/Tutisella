part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-described-by` attribute value.
///
/// [🇹🇷] HTML `aria-described-by` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-described-by` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaDescribedBy: HtmlAriaDescribedBy("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaDescribedBy extends HtmlAttributeValue {
  const HtmlAriaDescribedBy(String super.value) : super._();
  factory HtmlAriaDescribedBy.tokens(List<String> values) =>
      HtmlAriaDescribedBy(_htmlTokens(values));
}
