part of '../attributes.dart';

/// [🇬🇧] Typed HTML `item-id` attribute value.
///
/// [🇹🇷] HTML `item-id` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `item-id` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(itemId: HtmlItemId("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlItemId extends HtmlAttributeValue {
  const HtmlItemId(String super.value) : super._();
  const HtmlItemId.url(String value) : this(value);
  factory HtmlItemId.uri(Uri value) => HtmlItemId(value.toString());
}
