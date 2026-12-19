part of '../attributes.dart';

/// [🇬🇧] Typed HTML `max-length` attribute value.
///
/// [🇹🇷] HTML `max-length` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `max-length` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(maxLength: HtmlMaxLength(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlMaxLength extends HtmlAttributeValue {
  HtmlMaxLength(int value) : super._(_htmlNumber(value, min: 0));
  HtmlMaxLength.number(int value) : this(value);
}
