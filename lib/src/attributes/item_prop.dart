part of '../attributes.dart';

/// [🇬🇧] Typed HTML `item-prop` attribute value.
///
/// [🇹🇷] HTML `item-prop` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `item-prop` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(itemProp: HtmlItemProp("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlItemProp extends HtmlAttributeValue {
  const HtmlItemProp(String super.value) : super._();
  factory HtmlItemProp.tokens(List<String> values) =>
      HtmlItemProp(_htmlTokens(values));
}
