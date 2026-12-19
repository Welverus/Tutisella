part of '../attributes.dart';

/// [🇬🇧] Typed HTML `class` attribute value.
///
/// [🇹🇷] HTML `class` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `class` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(className: HtmlClass("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlClass extends HtmlAttributeValue {
  const HtmlClass(String super.value) : super._();
  factory HtmlClass.tokens(List<String> values) =>
      HtmlClass(_htmlTokens(values));
}
