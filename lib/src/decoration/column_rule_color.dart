part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `column-rule-color` style property.
///
/// [🇹🇷] `column-rule-color` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `column-rule-color` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(columnRuleColor: ColumnRuleColor.inherit)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ColumnRuleColor extends PageDecorationValue {
  const ColumnRuleColor._(super.value) : super._();
  static const inherit = ColumnRuleColor._('inherit');
  static const initial = ColumnRuleColor._('initial');
  static const unset = ColumnRuleColor._('unset');
  static const revert = ColumnRuleColor._('revert');
  static const revertLayer = ColumnRuleColor._('revert-layer');
}
