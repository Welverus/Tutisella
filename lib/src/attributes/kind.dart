part of '../attributes.dart';

/// [🇬🇧] Typed HTML `kind` attribute value.
///
/// [🇹🇷] HTML `kind` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `kind` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(kind: HtmlKind.captions)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlKind extends HtmlAttributeValue {
  const HtmlKind._(super.value) : super._();
  static const captions = HtmlKind._("captions");
  static const chapters = HtmlKind._("chapters");
  static const descriptions = HtmlKind._("descriptions");
  static const metadata = HtmlKind._("metadata");
  static const subtitles = HtmlKind._("subtitles");
}
