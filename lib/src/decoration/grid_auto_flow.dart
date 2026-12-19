part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `grid-auto-flow` style property.
///
/// [🇹🇷] `grid-auto-flow` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `grid-auto-flow` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(gridAutoFlow: GridAutoFlow.row)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class GridAutoFlow extends PageDecorationValue {
  const GridAutoFlow._(super.value) : super._();
  static const row = GridAutoFlow._('row');
  static const column = GridAutoFlow._('column');
  static const dense = GridAutoFlow._('dense');
  static const rowDense = GridAutoFlow._('row dense');
  static const columnDense = GridAutoFlow._('column dense');
  static const inherit = GridAutoFlow._('inherit');
  static const initial = GridAutoFlow._('initial');
  static const unset = GridAutoFlow._('unset');
  static const revert = GridAutoFlow._('revert');
  static const revertLayer = GridAutoFlow._('revert-layer');
}
