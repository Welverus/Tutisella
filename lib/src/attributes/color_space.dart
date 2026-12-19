part of '../attributes.dart';

/// [🇬🇧] Typed HTML `color-space` attribute value.
///
/// [🇹🇷] HTML `color-space` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `color-space` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(colorSpace: HtmlColorSpace.displayP3)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlColorSpace extends HtmlAttributeValue {
  const HtmlColorSpace._(super.value) : super._();
  static const displayP3 = HtmlColorSpace._("display-p3");
  static const limitedSrgb = HtmlColorSpace._("limited-srgb");
}
