part of '../attributes.dart';

/// [🇬🇧] Typed HTML `codebase` attribute value.
///
/// [🇹🇷] HTML `codebase` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `codebase` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(codebase: HtmlCodebase("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlCodebase extends HtmlAttributeValue {
  const HtmlCodebase(String super.value) : super._();
  const HtmlCodebase.url(String value) : this(value);
  factory HtmlCodebase.uri(Uri value) => HtmlCodebase(value.toString());
}
