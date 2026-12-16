part of '../decoration.dart';

final class BorderBlockEndStyle extends PageDecorationValue {
  const BorderBlockEndStyle._(super.value) : super._();
  static const none = BorderBlockEndStyle._('none');
  static const hidden = BorderBlockEndStyle._('hidden');
  static const dotted = BorderBlockEndStyle._('dotted');
  static const dashed = BorderBlockEndStyle._('dashed');
  static const solid = BorderBlockEndStyle._('solid');
  static const double = BorderBlockEndStyle._('double');
  static const groove = BorderBlockEndStyle._('groove');
  static const ridge = BorderBlockEndStyle._('ridge');
  static const inset = BorderBlockEndStyle._('inset');
  static const outset = BorderBlockEndStyle._('outset');
  static const inherit = BorderBlockEndStyle._('inherit');
  static const initial = BorderBlockEndStyle._('initial');
  static const unset = BorderBlockEndStyle._('unset');
  static const revert = BorderBlockEndStyle._('revert');
  static const revertLayer = BorderBlockEndStyle._('revert-layer');
}
