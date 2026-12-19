part of '../attributes.dart';

/// [🇬🇧] Typed HTML `capture` attribute value.
///
/// [🇹🇷] HTML `capture` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `capture` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(capture: HtmlCapture("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlCapture extends HtmlAttributeValue {
  const HtmlCapture(String super.value) : super._();
  static const environment = HtmlCapture("environment");
  static const user = HtmlCapture("user");
}
