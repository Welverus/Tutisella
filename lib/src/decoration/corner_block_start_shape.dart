part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `corner-block-start-shape` style property.
///
/// [🇹🇷] `corner-block-start-shape` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `corner-block-start-shape` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(cornerBlockStartShape: CornerBlockStartShape.round)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class CornerBlockStartShape extends PageDecorationValue {
  const CornerBlockStartShape._(super.value) : super._();
  static const round = CornerBlockStartShape._('round');
  static const scoop = CornerBlockStartShape._('scoop');
  static const bevel = CornerBlockStartShape._('bevel');
  static const notch = CornerBlockStartShape._('notch');
  static const square = CornerBlockStartShape._('square');
  static const squircle = CornerBlockStartShape._('squircle');
  static const inherit = CornerBlockStartShape._('inherit');
  static const initial = CornerBlockStartShape._('initial');
  static const unset = CornerBlockStartShape._('unset');
  static const revert = CornerBlockStartShape._('revert');
  static const revertLayer = CornerBlockStartShape._('revert-layer');
}
