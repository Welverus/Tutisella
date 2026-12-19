part of '../attributes.dart';

/// [🇬🇧] Typed HTML `download` attribute value.
///
/// [🇹🇷] HTML `download` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `download` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(download: HtmlDownload.yes)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlDownload extends HtmlAttributeValue {
  const HtmlDownload(String super.filename) : super._();
  const HtmlDownload._(super.value) : super._();
  static const yes = HtmlDownload._(true);
  static const no = HtmlDownload._(false);
}
