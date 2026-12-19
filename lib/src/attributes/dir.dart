part of '../attributes.dart';

/// [🇬🇧] Typed HTML `dir` attribute value.
///
/// [🇹🇷] HTML `dir` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `dir` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(dir: HtmlDir.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlDir extends HtmlAttributeValue {
  const HtmlDir._(super.value) : super._();
  static const auto = HtmlDir._("auto");
  static const ltr = HtmlDir._("ltr");
  static const rtl = HtmlDir._("rtl");
}
