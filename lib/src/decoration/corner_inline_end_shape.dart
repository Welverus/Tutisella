part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `corner-inline-end-shape` style property.
///
/// [🇹🇷] `corner-inline-end-shape` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `corner-inline-end-shape` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(cornerInlineEndShape: CornerInlineEndShape.round)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class CornerInlineEndShape extends PageDecorationValue {
  const CornerInlineEndShape._(super.value) : super._();
  static const round = CornerInlineEndShape._('round');
  static const scoop = CornerInlineEndShape._('scoop');
  static const bevel = CornerInlineEndShape._('bevel');
  static const notch = CornerInlineEndShape._('notch');
  static const square = CornerInlineEndShape._('square');
  static const squircle = CornerInlineEndShape._('squircle');
  static const inherit = CornerInlineEndShape._('inherit');
  static const initial = CornerInlineEndShape._('initial');
  static const unset = CornerInlineEndShape._('unset');
  static const revert = CornerInlineEndShape._('revert');
  static const revertLayer = CornerInlineEndShape._('revert-layer');
}
