part of '../attributes.dart';

/// [🇬🇧] Typed HTML `wrap` attribute value.
///
/// [🇹🇷] HTML `wrap` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `wrap` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(wrap: HtmlWrap.hard)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlWrap extends HtmlAttributeValue {
  const HtmlWrap._(super.value) : super._();
  static const hard = HtmlWrap._("hard");
  static const soft = HtmlWrap._("soft");
}
