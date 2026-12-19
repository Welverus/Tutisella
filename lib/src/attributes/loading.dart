part of '../attributes.dart';

/// [🇬🇧] Typed HTML `loading` attribute value.
///
/// [🇹🇷] HTML `loading` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `loading` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(loading: HtmlLoading.eager)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlLoading extends HtmlAttributeValue {
  const HtmlLoading._(super.value) : super._();
  static const eager = HtmlLoading._("eager");
  static const lazy = HtmlLoading._("lazy");
}
