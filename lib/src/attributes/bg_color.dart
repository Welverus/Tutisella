part of '../attributes.dart';

/// [🇬🇧] Typed HTML `bg-color` attribute value.
///
/// [🇹🇷] HTML `bg-color` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `bg-color` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(bgColor: HtmlBgColor("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlBgColor extends HtmlAttributeValue {
  const HtmlBgColor(String super.value) : super._();
}
