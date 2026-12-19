part of '../attributes.dart';

/// [🇬🇧] Typed HTML `export-parts` attribute value.
///
/// [🇹🇷] HTML `export-parts` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `export-parts` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(exportParts: HtmlExportParts("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlExportParts extends HtmlAttributeValue {
  const HtmlExportParts(String super.value) : super._();
  factory HtmlExportParts.tokens(List<String> values) =>
      HtmlExportParts(_htmlTokens(values));
}
