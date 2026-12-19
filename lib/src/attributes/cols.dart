part of '../attributes.dart';

/// [🇬🇧] Typed HTML `cols` attribute value.
///
/// [🇹🇷] HTML `cols` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `cols` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(cols: HtmlCols(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlCols extends HtmlAttributeValue {
  HtmlCols(int value) : super._(_htmlNumber(value, min: 1));
  HtmlCols.number(int value) : this(value);
}
