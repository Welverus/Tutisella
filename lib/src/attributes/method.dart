part of '../attributes.dart';

/// [🇬🇧] Typed HTML `method` attribute value.
///
/// [🇹🇷] HTML `method` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `method` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(method: HtmlMethod.dialog)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlMethod extends HtmlAttributeValue {
  const HtmlMethod._(super.value) : super._();
  static const dialog = HtmlMethod._("dialog");
  static const get = HtmlMethod._("get");
  static const post = HtmlMethod._("post");
}
