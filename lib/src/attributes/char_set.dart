part of '../attributes.dart';

/// [🇬🇧] Typed HTML `char-set` attribute value.
///
/// [🇹🇷] HTML `char-set` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `char-set` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(charSet: HtmlCharSet("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlCharSet extends HtmlAttributeValue {
  const HtmlCharSet(String super.value) : super._();
  static const utf8 = HtmlCharSet("utf-8");
}
