part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `font-synthesis-weight` style property.
///
/// [🇹🇷] `font-synthesis-weight` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `font-synthesis-weight` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(fontSynthesisWeight: FontSynthesisWeight.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FontSynthesisWeight extends PageDecorationValue {
  const FontSynthesisWeight._(super.value) : super._();
  static const auto = FontSynthesisWeight._('auto');
  static const none = FontSynthesisWeight._('none');
  static const inherit = FontSynthesisWeight._('inherit');
  static const initial = FontSynthesisWeight._('initial');
  static const unset = FontSynthesisWeight._('unset');
  static const revert = FontSynthesisWeight._('revert');
  static const revertLayer = FontSynthesisWeight._('revert-layer');
}
