part of '../decoration.dart';

final class BorderBlockStartStyle extends PageDecorationValue {
  const BorderBlockStartStyle._(super.value) : super._();
  static const none = BorderBlockStartStyle._('none');
  static const hidden = BorderBlockStartStyle._('hidden');
  static const dotted = BorderBlockStartStyle._('dotted');
  static const dashed = BorderBlockStartStyle._('dashed');
  static const solid = BorderBlockStartStyle._('solid');
  static const double = BorderBlockStartStyle._('double');
  static const groove = BorderBlockStartStyle._('groove');
  static const ridge = BorderBlockStartStyle._('ridge');
  static const inset = BorderBlockStartStyle._('inset');
  static const outset = BorderBlockStartStyle._('outset');
  static const inherit = BorderBlockStartStyle._('inherit');
  static const initial = BorderBlockStartStyle._('initial');
  static const unset = BorderBlockStartStyle._('unset');
  static const revert = BorderBlockStartStyle._('revert');
  static const revertLayer = BorderBlockStartStyle._('revert-layer');
}
