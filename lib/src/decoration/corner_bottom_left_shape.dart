part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `corner-bottom-left-shape` style property.
///
/// [🇹🇷] `corner-bottom-left-shape` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `corner-bottom-left-shape` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(cornerBottomLeftShape: CornerBottomLeftShape.round)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class CornerBottomLeftShape extends PageDecorationValue {
  const CornerBottomLeftShape._(super.value) : super._();
  static const round = CornerBottomLeftShape._('round');
  static const scoop = CornerBottomLeftShape._('scoop');
  static const bevel = CornerBottomLeftShape._('bevel');
  static const notch = CornerBottomLeftShape._('notch');
  static const square = CornerBottomLeftShape._('square');
  static const squircle = CornerBottomLeftShape._('squircle');
  static const inherit = CornerBottomLeftShape._('inherit');
  static const initial = CornerBottomLeftShape._('initial');
  static const unset = CornerBottomLeftShape._('unset');
  static const revert = CornerBottomLeftShape._('revert');
  static const revertLayer = CornerBottomLeftShape._('revert-layer');
}
