part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-col-index` attribute value.
///
/// [🇹🇷] HTML `aria-col-index` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-col-index` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaColIndex: HtmlAriaColIndex(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaColIndex extends HtmlAttributeValue {
  HtmlAriaColIndex(int value) : super._(_htmlNumber(value, min: 1));
  HtmlAriaColIndex.number(int value) : this(value);
}
