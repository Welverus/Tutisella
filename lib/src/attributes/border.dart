part of '../attributes.dart';

/// [🇬🇧] Typed HTML `border` attribute value.
///
/// [🇹🇷] HTML `border` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `border` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(border: HtmlBorder(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlBorder extends HtmlAttributeValue {
  HtmlBorder(int value) : super._(_htmlNumber(value, min: 0));
  HtmlBorder.number(int value) : this(value);
}
