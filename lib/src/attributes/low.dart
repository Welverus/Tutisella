part of '../attributes.dart';

/// [🇬🇧] Typed HTML `low` attribute value.
///
/// [🇹🇷] HTML `low` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `low` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(low: HtmlLow(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlLow extends HtmlAttributeValue {
  HtmlLow(num value) : super._(_htmlNumber(value));
  HtmlLow.number(num value) : this(value);
}
