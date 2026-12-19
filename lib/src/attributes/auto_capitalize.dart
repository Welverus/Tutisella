part of '../attributes.dart';

/// [🇬🇧] Typed HTML `auto-capitalize` attribute value.
///
/// [🇹🇷] HTML `auto-capitalize` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `auto-capitalize` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(autoCapitalize: HtmlAutoCapitalize.characters)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAutoCapitalize extends HtmlAttributeValue {
  const HtmlAutoCapitalize._(super.value) : super._();
  static const characters = HtmlAutoCapitalize._("characters");
  static const none = HtmlAutoCapitalize._("none");
  static const off = HtmlAutoCapitalize._("off");
  static const on = HtmlAutoCapitalize._("on");
  static const sentences = HtmlAutoCapitalize._("sentences");
  static const words = HtmlAutoCapitalize._("words");
}
