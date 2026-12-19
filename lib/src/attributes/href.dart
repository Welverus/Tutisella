part of '../attributes.dart';

/// [🇬🇧] Typed HTML `href` attribute value.
///
/// [🇹🇷] HTML `href` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `href` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(href: HtmlHref("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlHref extends HtmlAttributeValue {
  const HtmlHref(String super.value) : super._();
  const HtmlHref.url(String value) : this(value);
  factory HtmlHref.uri(Uri value) => HtmlHref(value.toString());
}
