part of '../attributes.dart';

/// [🇬🇧] Typed HTML `alpha` attribute value.
///
/// [🇹🇷] HTML `alpha` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `alpha` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(alpha: HtmlAlpha(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAlpha extends HtmlAttributeValue {
  const HtmlAlpha(bool super.value) : super._();
  static const yes = HtmlAlpha(true);
  static const no = HtmlAlpha(false);
}
