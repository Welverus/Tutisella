part of '../attributes.dart';

/// [🇬🇧] Typed HTML `default` attribute value.
///
/// [🇹🇷] HTML `default` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `default` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(defaultValue: HtmlDefault(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlDefault extends HtmlAttributeValue {
  const HtmlDefault(bool super.value) : super._();
  static const yes = HtmlDefault(true);
  static const no = HtmlDefault(false);
}
