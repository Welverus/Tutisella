part of '../attributes.dart';

/// [🇬🇧] Typed HTML `form-no-validate` attribute value.
///
/// [🇹🇷] HTML `form-no-validate` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `form-no-validate` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(formNoValidate: HtmlFormNoValidate(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlFormNoValidate extends HtmlAttributeValue {
  const HtmlFormNoValidate(bool super.value) : super._();
  static const yes = HtmlFormNoValidate(true);
  static const no = HtmlFormNoValidate(false);
}
