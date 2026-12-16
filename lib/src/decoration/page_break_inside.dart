part of '../decoration.dart';

final class PageBreakInside extends PageDecorationValue {
  const PageBreakInside._(super.value) : super._();
  static const auto = PageBreakInside._('auto');
  static const avoid = PageBreakInside._('avoid');
  static const inherit = PageBreakInside._('inherit');
  static const initial = PageBreakInside._('initial');
  static const unset = PageBreakInside._('unset');
  static const revert = PageBreakInside._('revert');
  static const revertLayer = PageBreakInside._('revert-layer');
}
