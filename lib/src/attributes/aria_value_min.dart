part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-value-min` attribute value.
///
/// [🇹🇷] HTML `aria-value-min` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-value-min` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaValueMin: HtmlAriaValueMin(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaValueMin extends HtmlAttributeValue {
  HtmlAriaValueMin(num value) : super._(_htmlNumber(value));
  HtmlAriaValueMin.number(num value) : this(value);
}
