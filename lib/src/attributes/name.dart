part of '../attributes.dart';

/// [🇬🇧] Typed HTML `name` attribute value.
///
/// [🇹🇷] HTML `name` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `name` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(name: HtmlName("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlName extends HtmlAttributeValue {
  const HtmlName(String super.value) : super._();
}
