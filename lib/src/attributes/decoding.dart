part of '../attributes.dart';

/// [🇬🇧] Typed HTML `decoding` attribute value.
///
/// [🇹🇷] HTML `decoding` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `decoding` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(decoding: HtmlDecoding.async)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlDecoding extends HtmlAttributeValue {
  const HtmlDecoding._(super.value) : super._();
  static const async = HtmlDecoding._("async");
  static const auto = HtmlDecoding._("auto");
  static const sync = HtmlDecoding._("sync");
}
