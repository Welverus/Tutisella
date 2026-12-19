part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-value-max` attribute value.
///
/// [🇹🇷] HTML `aria-value-max` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-value-max` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaValueMax: HtmlAriaValueMax(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaValueMax extends HtmlAttributeValue {
  HtmlAriaValueMax(num value) : super._(_htmlNumber(value));
  HtmlAriaValueMax.number(num value) : this(value);
}
