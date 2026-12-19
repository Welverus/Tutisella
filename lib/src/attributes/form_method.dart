part of '../attributes.dart';

/// [🇬🇧] Typed HTML `form-method` attribute value.
///
/// [🇹🇷] HTML `form-method` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `form-method` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(formMethod: HtmlFormMethod.dialog)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlFormMethod extends HtmlAttributeValue {
  const HtmlFormMethod._(super.value) : super._();
  static const dialog = HtmlFormMethod._("dialog");
  static const get = HtmlFormMethod._("get");
  static const post = HtmlFormMethod._("post");
}
