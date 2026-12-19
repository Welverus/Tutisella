part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-value-now` attribute value.
///
/// [🇹🇷] HTML `aria-value-now` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-value-now` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaValueNow: HtmlAriaValueNow(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaValueNow extends HtmlAttributeValue {
  HtmlAriaValueNow(num value) : super._(_htmlNumber(value));
  HtmlAriaValueNow.number(num value) : this(value);
}
