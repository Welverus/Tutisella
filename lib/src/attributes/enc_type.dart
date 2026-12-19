part of '../attributes.dart';

/// [🇬🇧] Typed HTML `enc-type` attribute value.
///
/// [🇹🇷] HTML `enc-type` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `enc-type` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(encType: HtmlEncType.applicationXWwwFormUrlencoded)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlEncType extends HtmlAttributeValue {
  const HtmlEncType._(super.value) : super._();
  static const applicationXWwwFormUrlencoded = HtmlEncType._(
    "application/x-www-form-urlencoded",
  );
  static const multipartFormData = HtmlEncType._("multipart/form-data");
  static const textPlain = HtmlEncType._("text/plain");
}
