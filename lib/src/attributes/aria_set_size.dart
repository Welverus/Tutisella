part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-set-size` attribute value.
///
/// [🇹🇷] HTML `aria-set-size` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-set-size` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaSetSize: HtmlAriaSetSize(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaSetSize extends HtmlAttributeValue {
  HtmlAriaSetSize(int value) : super._(_htmlNumber(value, min: -1));
  HtmlAriaSetSize.number(int value) : this(value);
}
