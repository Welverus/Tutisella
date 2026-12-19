part of '../attributes.dart';

/// [🇬🇧] Typed HTML `use-map` attribute value.
///
/// [🇹🇷] HTML `use-map` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `use-map` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(useMap: HtmlUseMap("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlUseMap extends HtmlAttributeValue {
  const HtmlUseMap(String super.value) : super._();
  const HtmlUseMap.url(String value) : this(value);
  factory HtmlUseMap.uri(Uri value) => HtmlUseMap(value.toString());
}
