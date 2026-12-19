part of '../attributes.dart';

/// [🇬🇧] Typed HTML `loop` attribute value.
///
/// [🇹🇷] HTML `loop` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `loop` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(loop: HtmlLoop(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlLoop extends HtmlAttributeValue {
  const HtmlLoop(bool super.value) : super._();
  static const yes = HtmlLoop(true);
  static const no = HtmlLoop(false);
}
