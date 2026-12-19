part of '../attributes.dart';

/// [🇬🇧] Typed HTML `shadow-root-mode` attribute value.
///
/// [🇹🇷] HTML `shadow-root-mode` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `shadow-root-mode` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(shadowRootMode: HtmlShadowRootMode.closed)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlShadowRootMode extends HtmlAttributeValue {
  const HtmlShadowRootMode._(super.value) : super._();
  static const closed = HtmlShadowRootMode._("closed");
  static const open = HtmlShadowRootMode._("open");
}
