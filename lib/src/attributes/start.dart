part of '../attributes.dart';

/// [🇬🇧] Typed HTML `start` attribute value.
///
/// [🇹🇷] HTML `start` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `start` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(start: HtmlStart(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlStart extends HtmlAttributeValue {
  HtmlStart(int value) : super._(_htmlNumber(value));
  HtmlStart.number(int value) : this(value);
}
