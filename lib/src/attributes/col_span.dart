part of '../attributes.dart';

/// [🇬🇧] Typed HTML `col-span` attribute value.
///
/// [🇹🇷] HTML `col-span` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `col-span` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(colSpan: HtmlColSpan(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlColSpan extends HtmlAttributeValue {
  HtmlColSpan(int value) : super._(_htmlNumber(value, min: 1));
  HtmlColSpan.number(int value) : this(value);
}
