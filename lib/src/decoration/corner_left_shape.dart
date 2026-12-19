part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `corner-left-shape` style property.
///
/// [🇹🇷] `corner-left-shape` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `corner-left-shape` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(cornerLeftShape: CornerLeftShape.round)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class CornerLeftShape extends PageDecorationValue {
  const CornerLeftShape._(super.value) : super._();
  static const round = CornerLeftShape._('round');
  static const scoop = CornerLeftShape._('scoop');
  static const bevel = CornerLeftShape._('bevel');
  static const notch = CornerLeftShape._('notch');
  static const square = CornerLeftShape._('square');
  static const squircle = CornerLeftShape._('squircle');
  static const inherit = CornerLeftShape._('inherit');
  static const initial = CornerLeftShape._('initial');
  static const unset = CornerLeftShape._('unset');
  static const revert = CornerLeftShape._('revert');
  static const revertLayer = CornerLeftShape._('revert-layer');
}
