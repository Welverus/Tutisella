part of '../attributes.dart';

/// [🇬🇧] Typed HTML `shadow-root-clonable` attribute value.
///
/// [🇹🇷] HTML `shadow-root-clonable` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `shadow-root-clonable` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(shadowRootClonable: HtmlShadowRootClonable(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlShadowRootClonable extends HtmlAttributeValue {
  const HtmlShadowRootClonable(bool super.value) : super._();
  static const yes = HtmlShadowRootClonable(true);
  static const no = HtmlShadowRootClonable(false);
}
