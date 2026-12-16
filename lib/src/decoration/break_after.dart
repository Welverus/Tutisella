part of '../decoration.dart';

final class BreakAfter extends PageDecorationValue {
  const BreakAfter._(super.value) : super._();
  static const auto = BreakAfter._('auto');
  static const avoid = BreakAfter._('avoid');
  static const always = BreakAfter._('always');
  static const all = BreakAfter._('all');
  static const avoidPage = BreakAfter._('avoid-page');
  static const page = BreakAfter._('page');
  static const left = BreakAfter._('left');
  static const right = BreakAfter._('right');
  static const recto = BreakAfter._('recto');
  static const verso = BreakAfter._('verso');
  static const avoidColumn = BreakAfter._('avoid-column');
  static const column = BreakAfter._('column');
  static const avoidRegion = BreakAfter._('avoid-region');
  static const region = BreakAfter._('region');
  static const inherit = BreakAfter._('inherit');
  static const initial = BreakAfter._('initial');
  static const unset = BreakAfter._('unset');
  static const revert = BreakAfter._('revert');
  static const revertLayer = BreakAfter._('revert-layer');
}
