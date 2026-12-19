part of '../attributes.dart';

/// [🇬🇧] Typed HTML `preload` attribute value.
///
/// [🇹🇷] HTML `preload` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `preload` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(preload: HtmlPreload.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlPreload extends HtmlAttributeValue {
  const HtmlPreload._(super.value) : super._();
  static const auto = HtmlPreload._("auto");
  static const metadata = HtmlPreload._("metadata");
  static const none = HtmlPreload._("none");
}
