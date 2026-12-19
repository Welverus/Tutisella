part of '../attributes.dart';

/// [🇬🇧] Typed HTML `csp` attribute value.
///
/// [🇹🇷] HTML `csp` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `csp` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(csp: HtmlCsp("value"))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlCsp extends HtmlAttributeValue {
  const HtmlCsp(String super.value) : super._();
}
