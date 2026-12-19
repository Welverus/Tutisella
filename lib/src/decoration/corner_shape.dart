part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `corner-shape` style property.
///
/// [🇹🇷] `corner-shape` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `corner-shape` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(cornerShape: CornerShape.round)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class CornerShape extends PageDecorationValue {
  const CornerShape._(super.value) : super._();
  static const round = CornerShape._('round');
  static const scoop = CornerShape._('scoop');
  static const bevel = CornerShape._('bevel');
  static const notch = CornerShape._('notch');
  static const square = CornerShape._('square');
  static const squircle = CornerShape._('squircle');
  static const inherit = CornerShape._('inherit');
  static const initial = CornerShape._('initial');
  static const unset = CornerShape._('unset');
  static const revert = CornerShape._('revert');
  static const revertLayer = CornerShape._('revert-layer');
}
