part of '../attributes.dart';

/// [🇬🇧] Typed HTML `no-validate` attribute value.
///
/// [🇹🇷] HTML `no-validate` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `no-validate` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(noValidate: HtmlNoValidate(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlNoValidate extends HtmlAttributeValue {
  const HtmlNoValidate(bool super.value) : super._();
  static const yes = HtmlNoValidate(true);
  static const no = HtmlNoValidate(false);
}
