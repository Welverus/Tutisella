part of '../attributes.dart';

/// [🇬🇧] Typed HTML `left-margin` attribute value.
///
/// [🇹🇷] HTML `left-margin` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `left-margin` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(leftMargin: HtmlLeftMargin(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlLeftMargin extends HtmlAttributeValue {
  HtmlLeftMargin(int value) : super._(_htmlNumber(value, min: 0));
  HtmlLeftMargin.number(int value) : this(value);
}
