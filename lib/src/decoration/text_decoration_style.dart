part of '../decoration.dart';

final class TextDecorationStyle extends PageDecorationValue {
  const TextDecorationStyle._(super.value) : super._();
  static const solid = TextDecorationStyle._('solid');
  static const double = TextDecorationStyle._('double');
  static const dotted = TextDecorationStyle._('dotted');
  static const dashed = TextDecorationStyle._('dashed');
  static const wavy = TextDecorationStyle._('wavy');
  static const inherit = TextDecorationStyle._('inherit');
  static const initial = TextDecorationStyle._('initial');
  static const unset = TextDecorationStyle._('unset');
  static const revert = TextDecorationStyle._('revert');
  static const revertLayer = TextDecorationStyle._('revert-layer');
}
