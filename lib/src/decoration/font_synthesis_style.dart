part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `font-synthesis-style` style property.
///
/// [🇹🇷] `font-synthesis-style` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `font-synthesis-style` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(fontSynthesisStyle: FontSynthesisStyle.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FontSynthesisStyle extends PageDecorationValue {
  const FontSynthesisStyle._(super.value) : super._();
  static const auto = FontSynthesisStyle._('auto');
  static const none = FontSynthesisStyle._('none');
  static const inherit = FontSynthesisStyle._('inherit');
  static const initial = FontSynthesisStyle._('initial');
  static const unset = FontSynthesisStyle._('unset');
  static const revert = FontSynthesisStyle._('revert');
  static const revertLayer = FontSynthesisStyle._('revert-layer');
}
