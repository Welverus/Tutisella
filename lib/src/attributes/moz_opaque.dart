part of '../attributes.dart';

/// [🇬🇧] Typed HTML `moz-opaque` attribute value.
///
/// [🇹🇷] HTML `moz-opaque` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `moz-opaque` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(mozOpaque: HtmlMozOpaque(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlMozOpaque extends HtmlAttributeValue {
  const HtmlMozOpaque(bool super.value) : super._();
  static const yes = HtmlMozOpaque(true);
  static const no = HtmlMozOpaque(false);
}
