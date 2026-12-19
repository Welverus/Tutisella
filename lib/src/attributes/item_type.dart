part of '../attributes.dart';

/// [🇬🇧] Typed HTML `item-type` attribute value.
///
/// [🇹🇷] HTML `item-type` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `item-type` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(itemType: HtmlItemType("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlItemType extends HtmlAttributeValue {
  const HtmlItemType(String super.value) : super._();
  factory HtmlItemType.tokens(List<String> values) =>
      HtmlItemType(_htmlTokens(values));
}
