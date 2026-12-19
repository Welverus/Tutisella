part of '../attributes.dart';

/// [🇬🇧] Typed HTML `no-shade` attribute value.
///
/// [🇹🇷] HTML `no-shade` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `no-shade` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(noShade: HtmlNoShade(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlNoShade extends HtmlAttributeValue {
  const HtmlNoShade(bool super.value) : super._();
  static const yes = HtmlNoShade(true);
  static const no = HtmlNoShade(false);
}
