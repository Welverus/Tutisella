part of '../attributes.dart';

/// [🇬🇧] Typed HTML `shadow-root-delegates-focus` attribute value.
///
/// [🇹🇷] HTML `shadow-root-delegates-focus` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `shadow-root-delegates-focus` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(shadowRootDelegatesFocus: HtmlShadowRootDelegatesFocus(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlShadowRootDelegatesFocus extends HtmlAttributeValue {
  const HtmlShadowRootDelegatesFocus(bool super.value) : super._();
  static const yes = HtmlShadowRootDelegatesFocus(true);
  static const no = HtmlShadowRootDelegatesFocus(false);
}
