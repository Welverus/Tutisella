part of '../attributes.dart';

/// [🇬🇧] Typed HTML `optimum` attribute value.
///
/// [🇹🇷] HTML `optimum` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `optimum` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(optimum: HtmlOptimum(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOptimum extends HtmlAttributeValue {
  HtmlOptimum(num value) : super._(_htmlNumber(value));
  HtmlOptimum.number(num value) : this(value);
}
