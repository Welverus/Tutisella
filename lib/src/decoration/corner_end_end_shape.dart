part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `corner-end-end-shape` style property.
///
/// [🇹🇷] `corner-end-end-shape` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `corner-end-end-shape` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(cornerEndEndShape: CornerEndEndShape.round)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class CornerEndEndShape extends PageDecorationValue {
  const CornerEndEndShape._(super.value) : super._();
  static const round = CornerEndEndShape._('round');
  static const scoop = CornerEndEndShape._('scoop');
  static const bevel = CornerEndEndShape._('bevel');
  static const notch = CornerEndEndShape._('notch');
  static const square = CornerEndEndShape._('square');
  static const squircle = CornerEndEndShape._('squircle');
  static const inherit = CornerEndEndShape._('inherit');
  static const initial = CornerEndEndShape._('initial');
  static const unset = CornerEndEndShape._('unset');
  static const revert = CornerEndEndShape._('revert');
  static const revertLayer = CornerEndEndShape._('revert-layer');
}
