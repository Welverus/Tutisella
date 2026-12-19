part of '../attributes.dart';

/// [🇬🇧] Typed HTML `cross-origin` attribute value.
///
/// [🇹🇷] HTML `cross-origin` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `cross-origin` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(crossOrigin: HtmlCrossOrigin.anonymous)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlCrossOrigin extends HtmlAttributeValue {
  const HtmlCrossOrigin._(super.value) : super._();
  static const anonymous = HtmlCrossOrigin._("anonymous");
  static const useCredentials = HtmlCrossOrigin._("use-credentials");
}
