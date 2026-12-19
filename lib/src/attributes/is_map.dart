part of '../attributes.dart';

/// [🇬🇧] Typed HTML `is-map` attribute value.
///
/// [🇹🇷] HTML `is-map` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `is-map` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(isMap: HtmlIsMap(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlIsMap extends HtmlAttributeValue {
  const HtmlIsMap(bool super.value) : super._();
  static const yes = HtmlIsMap(true);
  static const no = HtmlIsMap(false);
}
