part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `font-synthesis` style property.
///
/// [🇹🇷] `font-synthesis` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `font-synthesis` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(fontSynthesis: FontSynthesis.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FontSynthesis extends PageDecorationValue {
  const FontSynthesis._(super.value) : super._();
  static const none = FontSynthesis._('none');
  static const weight = FontSynthesis._('weight');
  static const style = FontSynthesis._('style');
  static const smallCaps = FontSynthesis._('small-caps');
  static const position = FontSynthesis._('position');
  static const inherit = FontSynthesis._('inherit');
  static const initial = FontSynthesis._('initial');
  static const unset = FontSynthesis._('unset');
  static const revert = FontSynthesis._('revert');
  static const revertLayer = FontSynthesis._('revert-layer');
}
