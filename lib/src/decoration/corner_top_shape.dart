part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `corner-top-shape` style property.
///
/// [🇹🇷] `corner-top-shape` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `corner-top-shape` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(cornerTopShape: CornerTopShape.round)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class CornerTopShape extends PageDecorationValue {
  const CornerTopShape._(super.value) : super._();
  static const round = CornerTopShape._('round');
  static const scoop = CornerTopShape._('scoop');
  static const bevel = CornerTopShape._('bevel');
  static const notch = CornerTopShape._('notch');
  static const square = CornerTopShape._('square');
  static const squircle = CornerTopShape._('squircle');
  static const inherit = CornerTopShape._('inherit');
  static const initial = CornerTopShape._('initial');
  static const unset = CornerTopShape._('unset');
  static const revert = CornerTopShape._('revert');
  static const revertLayer = CornerTopShape._('revert-layer');
}
