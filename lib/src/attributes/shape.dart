part of '../attributes.dart';

/// [🇬🇧] Typed HTML `shape` attribute value.
///
/// [🇹🇷] HTML `shape` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `shape` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(shape: HtmlShape.circle)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlShape extends HtmlAttributeValue {
  const HtmlShape._(super.value) : super._();
  static const circle = HtmlShape._("circle");
  static const defaultValue = HtmlShape._("default");
  static const poly = HtmlShape._("poly");
  static const rect = HtmlShape._("rect");
}
