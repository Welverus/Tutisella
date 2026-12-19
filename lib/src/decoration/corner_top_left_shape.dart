part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `corner-top-left-shape` style property.
///
/// [🇹🇷] `corner-top-left-shape` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `corner-top-left-shape` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(cornerTopLeftShape: CornerTopLeftShape.round)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class CornerTopLeftShape extends PageDecorationValue {
  const CornerTopLeftShape._(super.value) : super._();
  static const round = CornerTopLeftShape._('round');
  static const scoop = CornerTopLeftShape._('scoop');
  static const bevel = CornerTopLeftShape._('bevel');
  static const notch = CornerTopLeftShape._('notch');
  static const square = CornerTopLeftShape._('square');
  static const squircle = CornerTopLeftShape._('squircle');
  static const inherit = CornerTopLeftShape._('inherit');
  static const initial = CornerTopLeftShape._('initial');
  static const unset = CornerTopLeftShape._('unset');
  static const revert = CornerTopLeftShape._('revert');
  static const revertLayer = CornerTopLeftShape._('revert-layer');
}
