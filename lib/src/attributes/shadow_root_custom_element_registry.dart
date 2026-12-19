part of '../attributes.dart';

/// [🇬🇧] Typed HTML `shadow-root-custom-element-registry` attribute value.
///
/// [🇹🇷] HTML `shadow-root-custom-element-registry` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `shadow-root-custom-element-registry` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(shadowRootCustomElementRegistry: HtmlShadowRootCustomElementRegistry(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlShadowRootCustomElementRegistry extends HtmlAttributeValue {
  const HtmlShadowRootCustomElementRegistry(bool super.value) : super._();
  static const yes = HtmlShadowRootCustomElementRegistry(true);
  static const no = HtmlShadowRootCustomElementRegistry(false);
}
