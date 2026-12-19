part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `corner-inline-start-shape` style property.
///
/// [🇹🇷] `corner-inline-start-shape` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `corner-inline-start-shape` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(cornerInlineStartShape: CornerInlineStartShape.round)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class CornerInlineStartShape extends PageDecorationValue {
  const CornerInlineStartShape._(super.value) : super._();
  static const round = CornerInlineStartShape._('round');
  static const scoop = CornerInlineStartShape._('scoop');
  static const bevel = CornerInlineStartShape._('bevel');
  static const notch = CornerInlineStartShape._('notch');
  static const square = CornerInlineStartShape._('square');
  static const squircle = CornerInlineStartShape._('squircle');
  static const inherit = CornerInlineStartShape._('inherit');
  static const initial = CornerInlineStartShape._('initial');
  static const unset = CornerInlineStartShape._('unset');
  static const revert = CornerInlineStartShape._('revert');
  static const revertLayer = CornerInlineStartShape._('revert-layer');
}
