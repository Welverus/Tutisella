part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `font-synthesis-position` style property.
///
/// [🇹🇷] `font-synthesis-position` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `font-synthesis-position` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(fontSynthesisPosition: FontSynthesisPosition.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FontSynthesisPosition extends PageDecorationValue {
  const FontSynthesisPosition._(super.value) : super._();
  static const auto = FontSynthesisPosition._('auto');
  static const none = FontSynthesisPosition._('none');
  static const inherit = FontSynthesisPosition._('inherit');
  static const initial = FontSynthesisPosition._('initial');
  static const unset = FontSynthesisPosition._('unset');
  static const revert = FontSynthesisPosition._('revert');
  static const revertLayer = FontSynthesisPosition._('revert-layer');
}
