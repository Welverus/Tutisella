part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `grid-area` style property.
///
/// [🇹🇷] `grid-area` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `grid-area` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(gridArea: GridArea.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class GridArea extends PageDecorationValue {
  const GridArea._(super.value) : super._();
  static const auto = GridArea._('auto');
  static const inherit = GridArea._('inherit');
  static const initial = GridArea._('initial');
  static const unset = GridArea._('unset');
  static const revert = GridArea._('revert');
  static const revertLayer = GridArea._('revert-layer');

  factory GridArea.number(int value) =>
      GridArea._(_cssNumber(value, integer: true));
}
