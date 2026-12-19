part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-row-index` attribute value.
///
/// [🇹🇷] HTML `aria-row-index` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-row-index` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaRowIndex: HtmlAriaRowIndex(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaRowIndex extends HtmlAttributeValue {
  HtmlAriaRowIndex(int value) : super._(_htmlNumber(value, min: 1));
  HtmlAriaRowIndex.number(int value) : this(value);
}
