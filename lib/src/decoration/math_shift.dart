part of '../decoration.dart';

final class MathShift extends PageDecorationValue {
  const MathShift._(super.value) : super._();
  static const normal = MathShift._('normal');
  static const compact = MathShift._('compact');
  static const inherit = MathShift._('inherit');
  static const initial = MathShift._('initial');
  static const unset = MathShift._('unset');
  static const revert = MathShift._('revert');
  static const revertLayer = MathShift._('revert-layer');
}
