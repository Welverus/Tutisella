part of '../attributes.dart';

/// [🇬🇧] Typed HTML `scoped` attribute value.
///
/// [🇹🇷] HTML `scoped` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `scoped` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(scoped: HtmlScoped(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlScoped extends HtmlAttributeValue {
  const HtmlScoped(bool super.value) : super._();
  static const yes = HtmlScoped(true);
  static const no = HtmlScoped(false);
}
