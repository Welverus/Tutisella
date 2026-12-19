part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `corner-top-right-shape` style property.
///
/// [🇹🇷] `corner-top-right-shape` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `corner-top-right-shape` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(cornerTopRightShape: CornerTopRightShape.round)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class CornerTopRightShape extends PageDecorationValue {
  const CornerTopRightShape._(super.value) : super._();
  static const round = CornerTopRightShape._('round');
  static const scoop = CornerTopRightShape._('scoop');
  static const bevel = CornerTopRightShape._('bevel');
  static const notch = CornerTopRightShape._('notch');
  static const square = CornerTopRightShape._('square');
  static const squircle = CornerTopRightShape._('squircle');
  static const inherit = CornerTopRightShape._('inherit');
  static const initial = CornerTopRightShape._('initial');
  static const unset = CornerTopRightShape._('unset');
  static const revert = CornerTopRightShape._('revert');
  static const revertLayer = CornerTopRightShape._('revert-layer');
}
