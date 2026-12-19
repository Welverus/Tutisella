part of '../attributes.dart';

/// [🇬🇧] Typed HTML `shadow-root-slot-assignment` attribute value.
///
/// [🇹🇷] HTML `shadow-root-slot-assignment` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `shadow-root-slot-assignment` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(shadowRootSlotAssignment: HtmlShadowRootSlotAssignment.manual)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlShadowRootSlotAssignment extends HtmlAttributeValue {
  const HtmlShadowRootSlotAssignment._(super.value) : super._();
  static const manual = HtmlShadowRootSlotAssignment._("manual");
}
