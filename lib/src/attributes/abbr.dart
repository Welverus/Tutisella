part of '../attributes.dart';

/// [🇬🇧] Typed HTML `abbr` attribute value.
///
/// [🇹🇷] HTML `abbr` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `abbr` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(abbr: HtmlAbbr("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAbbr extends HtmlAttributeValue {
  const HtmlAbbr(String super.value) : super._();
}
