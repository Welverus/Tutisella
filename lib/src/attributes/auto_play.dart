part of '../attributes.dart';

/// [🇬🇧] Typed HTML `auto-play` attribute value.
///
/// [🇹🇷] HTML `auto-play` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `auto-play` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(autoPlay: HtmlAutoPlay(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAutoPlay extends HtmlAttributeValue {
  const HtmlAutoPlay(bool super.value) : super._();
  static const yes = HtmlAutoPlay(true);
  static const no = HtmlAutoPlay(false);
}
