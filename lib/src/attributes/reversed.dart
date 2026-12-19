part of '../attributes.dart';

/// [🇬🇧] Typed HTML `reversed` attribute value.
///
/// [🇹🇷] HTML `reversed` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `reversed` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(reversed: HtmlReversed(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlReversed extends HtmlAttributeValue {
  const HtmlReversed(bool super.value) : super._();
  static const yes = HtmlReversed(true);
  static const no = HtmlReversed(false);
}
