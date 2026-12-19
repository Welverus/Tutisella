part of '../attributes.dart';

/// [🇬🇧] Typed HTML `row-span` attribute value.
///
/// [🇹🇷] HTML `row-span` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `row-span` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(rowSpan: HtmlRowSpan(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlRowSpan extends HtmlAttributeValue {
  HtmlRowSpan(int value) : super._(_htmlNumber(value, min: 0));
  HtmlRowSpan.number(int value) : this(value);
}
