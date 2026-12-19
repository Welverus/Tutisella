part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `corner-right-shape` style property.
///
/// [🇹🇷] `corner-right-shape` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `corner-right-shape` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(cornerRightShape: CornerRightShape.round)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class CornerRightShape extends PageDecorationValue {
  const CornerRightShape._(super.value) : super._();
  static const round = CornerRightShape._('round');
  static const scoop = CornerRightShape._('scoop');
  static const bevel = CornerRightShape._('bevel');
  static const notch = CornerRightShape._('notch');
  static const square = CornerRightShape._('square');
  static const squircle = CornerRightShape._('squircle');
  static const inherit = CornerRightShape._('inherit');
  static const initial = CornerRightShape._('initial');
  static const unset = CornerRightShape._('unset');
  static const revert = CornerRightShape._('revert');
  static const revertLayer = CornerRightShape._('revert-layer');
}
