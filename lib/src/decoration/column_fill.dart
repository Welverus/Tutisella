part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `column-fill` style property.
///
/// [🇹🇷] `column-fill` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `column-fill` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(columnFill: ColumnFill.auto)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ColumnFill extends PageDecorationValue {
  const ColumnFill._(super.value) : super._();
  static const auto = ColumnFill._('auto');
  static const balance = ColumnFill._('balance');
  static const inherit = ColumnFill._('inherit');
  static const initial = ColumnFill._('initial');
  static const unset = ColumnFill._('unset');
  static const revert = ColumnFill._('revert');
  static const revertLayer = ColumnFill._('revert-layer');
}
