part of '../attributes.dart';

/// [🇬🇧] Typed HTML `virtual-keyboard-policy` attribute value.
///
/// [🇹🇷] HTML `virtual-keyboard-policy` niteliği için tipli değer sınıfıdır.
///
/// [🇮🇳] HTML `virtual-keyboard-policy` एट्रिब्यूट के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Attributes(virtualKeyboardPolicy: HtmlVirtualKeyboardPolicy.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class HtmlVirtualKeyboardPolicy extends HtmlAttributeValue {
  const HtmlVirtualKeyboardPolicy._(super.value) : super._();
  static const auto = HtmlVirtualKeyboardPolicy._("auto");
  static const manual = HtmlVirtualKeyboardPolicy._("manual");
}
