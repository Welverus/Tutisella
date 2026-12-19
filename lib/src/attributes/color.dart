part of '../attributes.dart';

/// [🇬🇧] Typed HTML `color` attribute value.
///
/// [🇹🇷] HTML `color` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `color` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(color: HtmlColor("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlColor extends HtmlAttributeValue {
  const HtmlColor(String super.value) : super._();
}
