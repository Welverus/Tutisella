part of '../attributes.dart';

/// [🇬🇧] Typed HTML `shadow-root-serializable` attribute value.
///
/// [🇹🇷] HTML `shadow-root-serializable` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `shadow-root-serializable` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(shadowRootSerializable: HtmlShadowRootSerializable(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlShadowRootSerializable extends HtmlAttributeValue {
  const HtmlShadowRootSerializable(bool super.value) : super._();
  static const yes = HtmlShadowRootSerializable(true);
  static const no = HtmlShadowRootSerializable(false);
}
