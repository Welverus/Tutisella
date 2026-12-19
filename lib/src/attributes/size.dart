part of '../attributes.dart';

/// [🇬🇧] Typed HTML `size` attribute value.
///
/// [🇹🇷] HTML `size` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `size` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(size: HtmlSize(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlSize extends HtmlAttributeValue {
  HtmlSize(int value) : super._(_htmlNumber(value, min: 1));
  HtmlSize.number(int value) : this(value);
}
