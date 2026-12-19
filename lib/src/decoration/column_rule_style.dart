part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `column-rule-style` style property.
///
/// [🇹🇷] `column-rule-style` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `column-rule-style` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(columnRuleStyle: ColumnRuleStyle.none)
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ColumnRuleStyle extends PageDecorationValue {
  const ColumnRuleStyle._(super.value) : super._();
  static const none = ColumnRuleStyle._('none');
  static const hidden = ColumnRuleStyle._('hidden');
  static const dotted = ColumnRuleStyle._('dotted');
  static const dashed = ColumnRuleStyle._('dashed');
  static const solid = ColumnRuleStyle._('solid');
  static const double = ColumnRuleStyle._('double');
  static const groove = ColumnRuleStyle._('groove');
  static const ridge = ColumnRuleStyle._('ridge');
  static const inset = ColumnRuleStyle._('inset');
  static const outset = ColumnRuleStyle._('outset');
  static const inherit = ColumnRuleStyle._('inherit');
  static const initial = ColumnRuleStyle._('initial');
  static const unset = ColumnRuleStyle._('unset');
  static const revert = ColumnRuleStyle._('revert');
  static const revertLayer = ColumnRuleStyle._('revert-layer');
}
