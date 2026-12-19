part of '../attributes.dart';

/// [🇬🇧] Typed HTML `no-module` attribute value.
///
/// [🇹🇷] HTML `no-module` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `no-module` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(noModule: HtmlNoModule(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlNoModule extends HtmlAttributeValue {
  const HtmlNoModule(bool super.value) : super._();
  static const yes = HtmlNoModule(true);
  static const no = HtmlNoModule(false);
}
