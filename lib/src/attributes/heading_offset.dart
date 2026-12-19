part of '../attributes.dart';

/// [🇬🇧] Typed HTML `heading-offset` attribute value.
///
/// [🇹🇷] HTML `heading-offset` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `heading-offset` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(headingOffset: HtmlHeadingOffset(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlHeadingOffset extends HtmlAttributeValue {
  HtmlHeadingOffset(int value) : super._(_htmlNumber(value, min: 0, max: 8));
  HtmlHeadingOffset.number(int value) : this(value);
}
