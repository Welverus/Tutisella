part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `grid-column` style property.
///
/// [🇹🇷] `grid-column` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `grid-column` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(gridColumn: GridColumn.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class GridColumn extends PageDecorationValue {
  const GridColumn._(super.value) : super._();
  static const auto = GridColumn._('auto');
  static const inherit = GridColumn._('inherit');
  static const initial = GridColumn._('initial');
  static const unset = GridColumn._('unset');
  static const revert = GridColumn._('revert');
  static const revertLayer = GridColumn._('revert-layer');

  factory GridColumn.number(int value) =>
      GridColumn._(_cssNumber(value, integer: true));
}
