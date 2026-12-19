part of '../attributes.dart';

/// [🇬🇧] Typed HTML `popover` attribute value.
///
/// [🇹🇷] HTML `popover` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `popover` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(popover: HtmlPopover.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlPopover extends HtmlAttributeValue {
  const HtmlPopover._(super.value) : super._();
  static const auto = HtmlPopover._("auto");
  static const hint = HtmlPopover._("hint");
  static const manual = HtmlPopover._("manual");
}
