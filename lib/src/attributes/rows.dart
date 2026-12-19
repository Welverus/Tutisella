part of '../attributes.dart';

/// [🇬🇧] Typed HTML `rows` attribute value.
///
/// [🇹🇷] HTML `rows` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `rows` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(rows: HtmlRows(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlRows extends HtmlAttributeValue {
  HtmlRows(int value) : super._(_htmlNumber(value, min: 1));
  HtmlRows.number(int value) : this(value);
}
