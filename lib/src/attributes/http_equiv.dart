part of '../attributes.dart';

/// [🇬🇧] Typed HTML `http-equiv` attribute value.
///
/// [🇹🇷] HTML `http-equiv` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `http-equiv` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(httpEquiv: HtmlHttpEquiv("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlHttpEquiv extends HtmlAttributeValue {
  const HtmlHttpEquiv(String super.value) : super._();
  static const contentSecurityPolicy = HtmlHttpEquiv("content-security-policy");
  static const contentType = HtmlHttpEquiv("content-type");
  static const defaultStyle = HtmlHttpEquiv("default-style");
  static const refresh = HtmlHttpEquiv("refresh");
  static const xUaCompatible = HtmlHttpEquiv("x-ua-compatible");
}
