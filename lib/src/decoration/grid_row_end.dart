part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `grid-row-end` style property.
///
/// [🇹🇷] `grid-row-end` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `grid-row-end` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(gridRowEnd: GridRowEnd.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class GridRowEnd extends PageDecorationValue {
  const GridRowEnd._(super.value) : super._();
  static const auto = GridRowEnd._('auto');
  static const inherit = GridRowEnd._('inherit');
  static const initial = GridRowEnd._('initial');
  static const unset = GridRowEnd._('unset');
  static const revert = GridRowEnd._('revert');
  static const revertLayer = GridRowEnd._('revert-layer');

  factory GridRowEnd.number(int value) =>
      GridRowEnd._(_cssNumber(value, integer: true));
}
