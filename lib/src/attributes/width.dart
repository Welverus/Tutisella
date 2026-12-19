part of '../attributes.dart';

/// [🇬🇧] Typed HTML `width` attribute value.
///
/// [🇹🇷] HTML `width` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `width` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(width: HtmlWidth(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlWidth extends HtmlAttributeValue {
  HtmlWidth(int value) : super._(_htmlNumber(value, min: 0));
  HtmlWidth.number(int value) : this(value);
}
