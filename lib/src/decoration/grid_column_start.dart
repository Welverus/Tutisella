part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `grid-column-start` style property.
///
/// [🇹🇷] `grid-column-start` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `grid-column-start` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(gridColumnStart: GridColumnStart.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class GridColumnStart extends PageDecorationValue {
  const GridColumnStart._(super.value) : super._();
  static const auto = GridColumnStart._('auto');
  static const inherit = GridColumnStart._('inherit');
  static const initial = GridColumnStart._('initial');
  static const unset = GridColumnStart._('unset');
  static const revert = GridColumnStart._('revert');
  static const revertLayer = GridColumnStart._('revert-layer');

  factory GridColumnStart.number(int value) =>
      GridColumnStart._(_cssNumber(value, integer: true));
}
