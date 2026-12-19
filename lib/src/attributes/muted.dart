part of '../attributes.dart';

/// [🇬🇧] Typed HTML `muted` attribute value.
///
/// [🇹🇷] HTML `muted` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `muted` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(muted: HtmlMuted(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlMuted extends HtmlAttributeValue {
  const HtmlMuted(bool super.value) : super._();
  static const yes = HtmlMuted(true);
  static const no = HtmlMuted(false);
}
