part of '../attributes.dart';

/// [🇬🇧] Typed HTML `async` attribute value.
///
/// [🇹🇷] HTML `async` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `async` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(async: HtmlAsync(true))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAsync extends HtmlAttributeValue {
  const HtmlAsync(bool super.value) : super._();
  static const yes = HtmlAsync(true);
  static const no = HtmlAsync(false);
}
