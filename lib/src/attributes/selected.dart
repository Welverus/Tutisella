part of '../attributes.dart';

/// [🇬🇧] Typed HTML `selected` attribute value.
///
/// [🇹🇷] HTML `selected` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `selected` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(selected: HtmlSelected(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlSelected extends HtmlAttributeValue {
  const HtmlSelected(bool super.value) : super._();
  static const yes = HtmlSelected(true);
  static const no = HtmlSelected(false);
}
