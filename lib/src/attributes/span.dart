part of '../attributes.dart';

/// [🇬🇧] Typed HTML `span` attribute value.
///
/// [🇹🇷] HTML `span` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `span` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(span: HtmlSpan(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlSpan extends HtmlAttributeValue {
  HtmlSpan(int value) : super._(_htmlNumber(value, min: 1));
  HtmlSpan.number(int value) : this(value);
}
