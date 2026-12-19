part of '../attributes.dart';

/// [🇬🇧] Typed HTML `checked` attribute value.
///
/// [🇹🇷] HTML `checked` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `checked` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(checked: HtmlChecked(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlChecked extends HtmlAttributeValue {
  const HtmlChecked(bool super.value) : super._();
  static const yes = HtmlChecked(true);
  static const no = HtmlChecked(false);
}
