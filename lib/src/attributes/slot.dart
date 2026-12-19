part of '../attributes.dart';

/// [🇬🇧] Typed HTML `slot` attribute value.
///
/// [🇹🇷] HTML `slot` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `slot` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(slot: HtmlSlot("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlSlot extends HtmlAttributeValue {
  const HtmlSlot(String super.value) : super._();
}
