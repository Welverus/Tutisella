part of '../attributes.dart';

/// [🇬🇧] Typed HTML `item-ref` attribute value.
///
/// [🇹🇷] HTML `item-ref` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `item-ref` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(itemRef: HtmlItemRef("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlItemRef extends HtmlAttributeValue {
  const HtmlItemRef(String super.value) : super._();
  factory HtmlItemRef.tokens(List<String> values) =>
      HtmlItemRef(_htmlTokens(values));
}
