part of '../attributes.dart';

/// [🇬🇧] Typed HTML `coords` attribute value.
///
/// [🇹🇷] HTML `coords` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `coords` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(coords: HtmlCoords("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlCoords extends HtmlAttributeValue {
  const HtmlCoords(String super.value) : super._();
}
