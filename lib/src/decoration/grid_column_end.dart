part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `grid-column-end` style property.
///
/// [🇹🇷] `grid-column-end` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `grid-column-end` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(gridColumnEnd: GridColumnEnd.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class GridColumnEnd extends PageDecorationValue {
  const GridColumnEnd._(super.value) : super._();
  static const auto = GridColumnEnd._('auto');
  static const inherit = GridColumnEnd._('inherit');
  static const initial = GridColumnEnd._('initial');
  static const unset = GridColumnEnd._('unset');
  static const revert = GridColumnEnd._('revert');
  static const revertLayer = GridColumnEnd._('revert-layer');

  factory GridColumnEnd.number(int value) =>
      GridColumnEnd._(_cssNumber(value, integer: true));
}
