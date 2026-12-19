part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `grid-row-start` style property.
///
/// [🇹🇷] `grid-row-start` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `grid-row-start` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(gridRowStart: GridRowStart.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class GridRowStart extends PageDecorationValue {
  const GridRowStart._(super.value) : super._();
  static const auto = GridRowStart._('auto');
  static const inherit = GridRowStart._('inherit');
  static const initial = GridRowStart._('initial');
  static const unset = GridRowStart._('unset');
  static const revert = GridRowStart._('revert');
  static const revertLayer = GridRowStart._('revert-layer');

  factory GridRowStart.number(int value) =>
      GridRowStart._(_cssNumber(value, integer: true));
}
