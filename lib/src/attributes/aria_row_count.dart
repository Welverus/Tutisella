part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-row-count` attribute value.
///
/// [🇹🇷] HTML `aria-row-count` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-row-count` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaRowCount: HtmlAriaRowCount(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaRowCount extends HtmlAttributeValue {
  HtmlAriaRowCount(int value) : super._(_htmlNumber(value, min: -1));
  HtmlAriaRowCount.number(int value) : this(value);
}
