part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-owns` attribute value.
///
/// [🇹🇷] HTML `aria-owns` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-owns` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaOwns: HtmlAriaOwns("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaOwns extends HtmlAttributeValue {
  const HtmlAriaOwns(String super.value) : super._();
  factory HtmlAriaOwns.tokens(List<String> values) =>
      HtmlAriaOwns(_htmlTokens(values));
}
