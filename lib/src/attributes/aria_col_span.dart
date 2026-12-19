part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-col-span` attribute value.
///
/// [🇹🇷] HTML `aria-col-span` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-col-span` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaColSpan: HtmlAriaColSpan(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaColSpan extends HtmlAttributeValue {
  HtmlAriaColSpan(int value) : super._(_htmlNumber(value, min: 1));
  HtmlAriaColSpan.number(int value) : this(value);
}
