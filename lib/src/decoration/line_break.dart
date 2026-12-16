part of '../decoration.dart';

final class LineBreak extends PageDecorationValue {
  const LineBreak._(super.value) : super._();
  static const auto = LineBreak._('auto');
  static const loose = LineBreak._('loose');
  static const normal = LineBreak._('normal');
  static const strict = LineBreak._('strict');
  static const anywhere = LineBreak._('anywhere');
  static const inherit = LineBreak._('inherit');
  static const initial = LineBreak._('initial');
  static const unset = LineBreak._('unset');
  static const revert = LineBreak._('revert');
  static const revertLayer = LineBreak._('revert-layer');
}
