part of '../attributes.dart';

/// [🇬🇧] Typed HTML `cite` attribute value.
///
/// [🇹🇷] HTML `cite` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `cite` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(cite: HtmlCite("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlCite extends HtmlAttributeValue {
  const HtmlCite(String super.value) : super._();
  const HtmlCite.url(String value) : this(value);
  factory HtmlCite.uri(Uri value) => HtmlCite(value.toString());
}
