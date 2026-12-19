part of '../attributes.dart';

/// [🇬🇧] Typed HTML `tab-index` attribute value.
///
/// [🇹🇷] HTML `tab-index` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `tab-index` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(tabIndex: HtmlTabIndex(1))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlTabIndex extends HtmlAttributeValue {
  HtmlTabIndex(int value) : super._(_htmlNumber(value));
  HtmlTabIndex.number(int value) : this(value);
}
