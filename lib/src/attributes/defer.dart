part of '../attributes.dart';

/// [🇬🇧] Typed HTML `defer` attribute value.
///
/// [🇹🇷] HTML `defer` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `defer` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(defer: HtmlDefer(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlDefer extends HtmlAttributeValue {
  const HtmlDefer(bool super.value) : super._();
  static const yes = HtmlDefer(true);
  static const no = HtmlDefer(false);
}
