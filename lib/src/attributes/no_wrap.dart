part of '../attributes.dart';

/// [🇬🇧] Typed HTML `no-wrap` attribute value.
///
/// [🇹🇷] HTML `no-wrap` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `no-wrap` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(noWrap: HtmlNoWrap(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlNoWrap extends HtmlAttributeValue {
  const HtmlNoWrap(bool super.value) : super._();
  static const yes = HtmlNoWrap(true);
  static const no = HtmlNoWrap(false);
}
