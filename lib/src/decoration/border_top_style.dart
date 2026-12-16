part of '../decoration.dart';

final class BorderTopStyle extends PageDecorationValue {
  const BorderTopStyle._(super.value) : super._();
  static const none = BorderTopStyle._('none');
  static const hidden = BorderTopStyle._('hidden');
  static const dotted = BorderTopStyle._('dotted');
  static const dashed = BorderTopStyle._('dashed');
  static const solid = BorderTopStyle._('solid');
  static const double = BorderTopStyle._('double');
  static const groove = BorderTopStyle._('groove');
  static const ridge = BorderTopStyle._('ridge');
  static const inset = BorderTopStyle._('inset');
  static const outset = BorderTopStyle._('outset');
  static const inherit = BorderTopStyle._('inherit');
  static const initial = BorderTopStyle._('initial');
  static const unset = BorderTopStyle._('unset');
  static const revert = BorderTopStyle._('revert');
  static const revertLayer = BorderTopStyle._('revert-layer');
}
