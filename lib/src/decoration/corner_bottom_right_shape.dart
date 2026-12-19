part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `corner-bottom-right-shape` style property.
///
/// [🇹🇷] `corner-bottom-right-shape` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `corner-bottom-right-shape` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(cornerBottomRightShape: CornerBottomRightShape.round)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class CornerBottomRightShape extends PageDecorationValue {
  const CornerBottomRightShape._(super.value) : super._();
  static const round = CornerBottomRightShape._('round');
  static const scoop = CornerBottomRightShape._('scoop');
  static const bevel = CornerBottomRightShape._('bevel');
  static const notch = CornerBottomRightShape._('notch');
  static const square = CornerBottomRightShape._('square');
  static const squircle = CornerBottomRightShape._('squircle');
  static const inherit = CornerBottomRightShape._('inherit');
  static const initial = CornerBottomRightShape._('initial');
  static const unset = CornerBottomRightShape._('unset');
  static const revert = CornerBottomRightShape._('revert');
  static const revertLayer = CornerBottomRightShape._('revert-layer');
}
