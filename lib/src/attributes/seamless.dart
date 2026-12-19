part of '../attributes.dart';

/// [🇬🇧] Typed HTML `seamless` attribute value.
///
/// [🇹🇷] HTML `seamless` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `seamless` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(seamless: HtmlSeamless(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlSeamless extends HtmlAttributeValue {
  const HtmlSeamless(bool super.value) : super._();
  static const yes = HtmlSeamless(true);
  static const no = HtmlSeamless(false);
}
