part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `corner-block-end-shape` style property.
///
/// [🇹🇷] `corner-block-end-shape` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `corner-block-end-shape` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(cornerBlockEndShape: CornerBlockEndShape.round)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class CornerBlockEndShape extends PageDecorationValue {
  const CornerBlockEndShape._(super.value) : super._();
  static const round = CornerBlockEndShape._('round');
  static const scoop = CornerBlockEndShape._('scoop');
  static const bevel = CornerBlockEndShape._('bevel');
  static const notch = CornerBlockEndShape._('notch');
  static const square = CornerBlockEndShape._('square');
  static const squircle = CornerBlockEndShape._('squircle');
  static const inherit = CornerBlockEndShape._('inherit');
  static const initial = CornerBlockEndShape._('initial');
  static const unset = CornerBlockEndShape._('unset');
  static const revert = CornerBlockEndShape._('revert');
  static const revertLayer = CornerBlockEndShape._('revert-layer');
}
