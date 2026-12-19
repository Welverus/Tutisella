part of '../attributes.dart';

/// [🇬🇧] Typed HTML `src` attribute value.
///
/// [🇹🇷] HTML `src` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `src` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(src: HtmlSrc("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlSrc extends HtmlAttributeValue {
  const HtmlSrc(String super.value) : super._();
  const HtmlSrc.url(String value) : this(value);
  factory HtmlSrc.uri(Uri value) => HtmlSrc(value.toString());
}
