part of '../decoration.dart';

final class PageBreakBefore extends PageDecorationValue {
  const PageBreakBefore._(super.value) : super._();
  static const auto = PageBreakBefore._('auto');
  static const always = PageBreakBefore._('always');
  static const avoid = PageBreakBefore._('avoid');
  static const left = PageBreakBefore._('left');
  static const right = PageBreakBefore._('right');
  static const recto = PageBreakBefore._('recto');
  static const verso = PageBreakBefore._('verso');
  static const inherit = PageBreakBefore._('inherit');
  static const initial = PageBreakBefore._('initial');
  static const unset = PageBreakBefore._('unset');
  static const revert = PageBreakBefore._('revert');
  static const revertLayer = PageBreakBefore._('revert-layer');
}
