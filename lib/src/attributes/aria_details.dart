part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-details` attribute value.
///
/// [🇹🇷] HTML `aria-details` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-details` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaDetails: HtmlAriaDetails("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaDetails extends HtmlAttributeValue {
  const HtmlAriaDetails(String super.value) : super._();
  factory HtmlAriaDetails.tokens(List<String> values) =>
      HtmlAriaDetails(_htmlTokens(values));
}
