part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `corner-bottom-shape` style property.
///
/// [🇹🇷] `corner-bottom-shape` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `corner-bottom-shape` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(cornerBottomShape: CornerBottomShape.round)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class CornerBottomShape extends PageDecorationValue {
  const CornerBottomShape._(super.value) : super._();
  static const round = CornerBottomShape._('round');
  static const scoop = CornerBottomShape._('scoop');
  static const bevel = CornerBottomShape._('bevel');
  static const notch = CornerBottomShape._('notch');
  static const square = CornerBottomShape._('square');
  static const squircle = CornerBottomShape._('squircle');
  static const inherit = CornerBottomShape._('inherit');
  static const initial = CornerBottomShape._('initial');
  static const unset = CornerBottomShape._('unset');
  static const revert = CornerBottomShape._('revert');
  static const revertLayer = CornerBottomShape._('revert-layer');
}
