part of '../attributes.dart';

/// [🇬🇧] Typed HTML `alt` attribute value.
///
/// [🇹🇷] HTML `alt` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `alt` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(alt: HtmlAlt("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAlt extends HtmlAttributeValue {
  const HtmlAlt(String super.value) : super._();
}
