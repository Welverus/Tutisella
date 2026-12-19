part of '../attributes.dart';

/// [🇬🇧] Typed HTML `high` attribute value.
///
/// [🇹🇷] HTML `high` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `high` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(high: HtmlHigh(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlHigh extends HtmlAttributeValue {
  HtmlHigh(num value) : super._(_htmlNumber(value));
  HtmlHigh.number(num value) : this(value);
}
