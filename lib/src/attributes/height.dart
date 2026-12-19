part of '../attributes.dart';

/// [🇬🇧] Typed HTML `height` attribute value.
///
/// [🇹🇷] HTML `height` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `height` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(height: HtmlHeight(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlHeight extends HtmlAttributeValue {
  HtmlHeight(int value) : super._(_htmlNumber(value, min: 0));
  HtmlHeight.number(int value) : this(value);
}
