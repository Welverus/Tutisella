part of '../attributes.dart';

/// [🇬🇧] Typed HTML `closed-by` attribute value.
///
/// [🇹🇷] HTML `closed-by` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `closed-by` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(closedBy: HtmlClosedBy.any)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlClosedBy extends HtmlAttributeValue {
  const HtmlClosedBy._(super.value) : super._();
  static const any = HtmlClosedBy._("any");
  static const closerequest = HtmlClosedBy._("closerequest");
  static const none = HtmlClosedBy._("none");
}
