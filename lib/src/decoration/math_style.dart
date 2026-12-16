part of '../decoration.dart';

final class MathStyle extends PageDecorationValue {
  const MathStyle._(super.value) : super._();
  static const normal = MathStyle._('normal');
  static const compact = MathStyle._('compact');
  static const inherit = MathStyle._('inherit');
  static const initial = MathStyle._('initial');
  static const unset = MathStyle._('unset');
  static const revert = MathStyle._('revert');
  static const revertLayer = MathStyle._('revert-layer');
}
