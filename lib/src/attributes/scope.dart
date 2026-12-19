part of '../attributes.dart';

/// [🇬🇧] Typed HTML `scope` attribute value.
///
/// [🇹🇷] HTML `scope` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `scope` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(scope: HtmlScope.col)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlScope extends HtmlAttributeValue {
  const HtmlScope._(super.value) : super._();
  static const col = HtmlScope._("col");
  static const colgroup = HtmlScope._("colgroup");
  static const row = HtmlScope._("row");
  static const rowgroup = HtmlScope._("rowgroup");
}
