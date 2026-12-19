part of '../attributes.dart';

/// [🇬🇧] Typed HTML `open` attribute value.
///
/// [🇹🇷] HTML `open` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `open` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(open: HtmlOpen(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlOpen extends HtmlAttributeValue {
  const HtmlOpen(bool super.value) : super._();
  static const yes = HtmlOpen(true);
  static const no = HtmlOpen(false);
}
