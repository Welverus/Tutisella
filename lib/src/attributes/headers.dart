part of '../attributes.dart';

/// [🇬🇧] Typed HTML `headers` attribute value.
///
/// [🇹🇷] HTML `headers` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `headers` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(headers: HtmlHeaders("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlHeaders extends HtmlAttributeValue {
  const HtmlHeaders(String super.value) : super._();
  factory HtmlHeaders.tokens(List<String> values) =>
      HtmlHeaders(_htmlTokens(values));
}
