part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-col-count` attribute value.
///
/// [🇹🇷] HTML `aria-col-count` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-col-count` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaColCount: HtmlAriaColCount(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaColCount extends HtmlAttributeValue {
  HtmlAriaColCount(int value) : super._(_htmlNumber(value, min: -1));
  HtmlAriaColCount.number(int value) : this(value);
}
