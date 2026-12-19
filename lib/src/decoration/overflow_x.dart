part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `overflow-x` style property.
///
/// [🇹🇷] `overflow-x` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `overflow-x` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(overflowX: OverflowX.visible)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class OverflowX extends PageDecorationValue {
  const OverflowX._(super.value) : super._();
  static const visible = OverflowX._('visible');
  static const hidden = OverflowX._('hidden');
  static const clip = OverflowX._('clip');
  static const scroll = OverflowX._('scroll');
  static const auto = OverflowX._('auto');
  static const overlay = OverflowX._('overlay');
  static const inherit = OverflowX._('inherit');
  static const initial = OverflowX._('initial');
  static const unset = OverflowX._('unset');
  static const revert = OverflowX._('revert');
  static const revertLayer = OverflowX._('revert-layer');
}
