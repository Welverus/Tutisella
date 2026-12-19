part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `table-layout` style property.
///
/// [🇹🇷] `table-layout` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `table-layout` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(tableLayout: TableLayout.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TableLayout extends PageDecorationValue {
  const TableLayout._(super.value) : super._();
  static const auto = TableLayout._('auto');
  static const fixed = TableLayout._('fixed');
  static const inherit = TableLayout._('inherit');
  static const initial = TableLayout._('initial');
  static const unset = TableLayout._('unset');
  static const revert = TableLayout._('revert');
  static const revertLayer = TableLayout._('revert-layer');
}
