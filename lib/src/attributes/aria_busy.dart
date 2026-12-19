part of '../attributes.dart';

/// [🇬🇧] Typed HTML `aria-busy` attribute value.
///
/// [🇹🇷] HTML `aria-busy` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `aria-busy` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(ariaBusy: HtmlAriaBusy.falseValue)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlAriaBusy extends HtmlAttributeValue {
  const HtmlAriaBusy._(super.value) : super._();
  static const falseValue = HtmlAriaBusy._("false");
  static const trueValue = HtmlAriaBusy._("true");
  factory HtmlAriaBusy.fromBool(bool value) => value ? trueValue : falseValue;
}
