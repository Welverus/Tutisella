part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-row-span` attribute value.
///
/// [🇹🇷] HTML `aria-row-span` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-row-span` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaRowSpan: HtmlAriaRowSpan(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaRowSpan extends HtmlAttributeValue {
  HtmlAriaRowSpan(int value) : super._(_htmlNumber(value, min: 1));
  HtmlAriaRowSpan.number(int value) : this(value);
}
