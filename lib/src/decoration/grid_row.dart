part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `grid-row` style property.
///
/// [🇹🇷] `grid-row` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `grid-row` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(gridRow: GridRow.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class GridRow extends PageDecorationValue {
  const GridRow._(super.value) : super._();
  static const auto = GridRow._('auto');
  static const inherit = GridRow._('inherit');
  static const initial = GridRow._('initial');
  static const unset = GridRow._('unset');
  static const revert = GridRow._('revert');
  static const revertLayer = GridRow._('revert-layer');

  factory GridRow.number(int value) =>
      GridRow._(_cssNumber(value, integer: true));
}
