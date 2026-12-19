part of '../attributes.dart';

/// [🇬🇧] Typed HTML `data` attribute value.
///
/// [🇹🇷] HTML `data` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `data` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(data: HtmlData("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlData extends HtmlAttributeValue {
  const HtmlData(String super.value) : super._();
  const HtmlData.url(String value) : this(value);
  factory HtmlData.uri(Uri value) => HtmlData(value.toString());
}
