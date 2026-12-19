part of '../attributes.dart';

/// [🇬🇧] Typed HTML `min-length` attribute value.
///
/// [🇹🇷] HTML `min-length` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `min-length` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(minLength: HtmlMinLength(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlMinLength extends HtmlAttributeValue {
  HtmlMinLength(int value) : super._(_htmlNumber(value, min: 0));
  HtmlMinLength.number(int value) : this(value);
}
