part of '../attributes.dart';

/// [🇬🇧] Typed HTML `accept-charset` attribute value.
///
/// [🇹🇷] HTML `accept-charset` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `accept-charset` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(acceptCharset: HtmlAcceptCharset("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAcceptCharset extends HtmlAttributeValue {
  const HtmlAcceptCharset(String super.value) : super._();
  static const utf8 = HtmlAcceptCharset("UTF-8");
}
