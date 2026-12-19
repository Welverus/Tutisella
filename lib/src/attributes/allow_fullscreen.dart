part of '../attributes.dart';

/// [🇬🇧] Typed HTML `allow-fullscreen` attribute value.
///
/// [🇹🇷] HTML `allow-fullscreen` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `allow-fullscreen` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(allowFullscreen: HtmlAllowFullscreen(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAllowFullscreen extends HtmlAttributeValue {
  const HtmlAllowFullscreen(bool super.value) : super._();
  static const yes = HtmlAllowFullscreen(true);
  static const no = HtmlAllowFullscreen(false);
}
