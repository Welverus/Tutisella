part of '../attributes.dart';

/// [🇬🇧] Typed HTML `auto-focus` attribute value.
///
/// [🇹🇷] HTML `auto-focus` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `auto-focus` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(autoFocus: HtmlAutoFocus(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAutoFocus extends HtmlAttributeValue {
  const HtmlAutoFocus(bool super.value) : super._();
  static const yes = HtmlAutoFocus(true);
  static const no = HtmlAutoFocus(false);
}
