part of '../attributes.dart';

/// [🇬🇧] Typed HTML `part` attribute value.
///
/// [🇹🇷] HTML `part` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `part` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(part: HtmlPart("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlPart extends HtmlAttributeValue {
  const HtmlPart(String super.value) : super._();
  factory HtmlPart.tokens(List<String> values) => HtmlPart(_htmlTokens(values));
}
