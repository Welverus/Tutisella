part of '../decoration.dart';

final class PageBreakAfter extends PageDecorationValue {
  const PageBreakAfter._(super.value) : super._();
  static const auto = PageBreakAfter._('auto');
  static const always = PageBreakAfter._('always');
  static const avoid = PageBreakAfter._('avoid');
  static const left = PageBreakAfter._('left');
  static const right = PageBreakAfter._('right');
  static const recto = PageBreakAfter._('recto');
  static const verso = PageBreakAfter._('verso');
  static const inherit = PageBreakAfter._('inherit');
  static const initial = PageBreakAfter._('initial');
  static const unset = PageBreakAfter._('unset');
  static const revert = PageBreakAfter._('revert');
  static const revertLayer = PageBreakAfter._('revert-layer');
}
