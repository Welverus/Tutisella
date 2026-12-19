part of '../attributes.dart';

/// [🇬🇧] Typed HTML `target` attribute value.
///
/// [🇹🇷] HTML `target` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `target` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(target: HtmlTarget("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlTarget extends HtmlAttributeValue {
  const HtmlTarget(String super.value) : super._();
  static const blank = HtmlTarget("_blank");
  static const parent = HtmlTarget("_parent");
  static const self = HtmlTarget("_self");
  static const top = HtmlTarget("_top");
}
