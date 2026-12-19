part of '../attributes.dart';

/// [🇬🇧] Typed HTML `blocking` attribute value.
///
/// [🇹🇷] HTML `blocking` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `blocking` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(blocking: HtmlBlocking.render)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlBlocking extends HtmlAttributeValue {
  const HtmlBlocking._(super.value) : super._();
  static const render = HtmlBlocking._("render");
  factory HtmlBlocking.combine(List<HtmlBlocking> values) =>
      HtmlBlocking._(values.map((value) => value.value.toString()).join(" "));
}
