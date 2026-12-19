part of '../attributes.dart';

/// [🇬🇧] Typed HTML `auto-correct` attribute value.
///
/// [🇹🇷] HTML `auto-correct` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `auto-correct` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(autoCorrect: HtmlAutoCorrect.off)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAutoCorrect extends HtmlAttributeValue {
  const HtmlAutoCorrect._(super.value) : super._();
  static const off = HtmlAutoCorrect._("off");
  static const on = HtmlAutoCorrect._("on");
}
