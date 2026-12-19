part of '../attributes.dart';

/// [🇬🇧] Typed HTML `archive` attribute value.
///
/// [🇹🇷] HTML `archive` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `archive` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(archive: HtmlArchive("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlArchive extends HtmlAttributeValue {
  const HtmlArchive(String super.value) : super._();
  factory HtmlArchive.tokens(List<String> values) =>
      HtmlArchive(_htmlTokens(values));
}
