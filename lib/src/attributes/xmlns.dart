part of '../attributes.dart';

/// [🇬🇧] Typed HTML `xmlns` attribute value.
///
/// [🇹🇷] HTML `xmlns` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `xmlns` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(xmlns: HtmlXmlns("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlXmlns extends HtmlAttributeValue {
  const HtmlXmlns(String super.value) : super._();
}
