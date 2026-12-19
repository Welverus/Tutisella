part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-sort` attribute value.
///
/// [🇹🇷] HTML `aria-sort` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-sort` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaSort: HtmlAriaSort.ascending)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaSort extends HtmlAttributeValue {
  const HtmlAriaSort._(super.value) : super._();
  static const ascending = HtmlAriaSort._("ascending");
  static const descending = HtmlAriaSort._("descending");
  static const none = HtmlAriaSort._("none");
  static const other = HtmlAriaSort._("other");
}
