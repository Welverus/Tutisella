part of '../attributes.dart';

/// [🇬🇧] Typed HTML `custom-element-registry` attribute value.
///
/// [🇹🇷] HTML `custom-element-registry` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `custom-element-registry` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(customElementRegistry: HtmlCustomElementRegistry(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlCustomElementRegistry extends HtmlAttributeValue {
  const HtmlCustomElementRegistry(bool super.value) : super._();
  static const yes = HtmlCustomElementRegistry(true);
  static const no = HtmlCustomElementRegistry(false);
}
