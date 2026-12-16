part of '../decoration.dart';

final class BorderStyle extends PageDecorationValue {
  const BorderStyle._(super.value) : super._();
  static const none = BorderStyle._('none');
  static const hidden = BorderStyle._('hidden');
  static const dotted = BorderStyle._('dotted');
  static const dashed = BorderStyle._('dashed');
  static const solid = BorderStyle._('solid');
  static const double = BorderStyle._('double');
  static const groove = BorderStyle._('groove');
  static const ridge = BorderStyle._('ridge');
  static const inset = BorderStyle._('inset');
  static const outset = BorderStyle._('outset');
  static const inherit = BorderStyle._('inherit');
  static const initial = BorderStyle._('initial');
  static const unset = BorderStyle._('unset');
  static const revert = BorderStyle._('revert');
  static const revertLayer = BorderStyle._('revert-layer');
}
