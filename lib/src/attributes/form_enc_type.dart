part of '../attributes.dart';

/// [🇬🇧] Typed HTML `form-enc-type` attribute value.
///
/// [🇹🇷] HTML `form-enc-type` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `form-enc-type` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(formEncType: HtmlFormEncType.applicationXWwwFormUrlencoded)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlFormEncType extends HtmlAttributeValue {
  const HtmlFormEncType._(super.value) : super._();
  static const applicationXWwwFormUrlencoded = HtmlFormEncType._(
    "application/x-www-form-urlencoded",
  );
  static const multipartFormData = HtmlFormEncType._("multipart/form-data");
  static const textPlain = HtmlFormEncType._("text/plain");
}
