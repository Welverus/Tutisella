part of '../decoration.dart';

final class ScrollbarGutter extends PageDecorationValue {
  const ScrollbarGutter._(super.value) : super._();
  static const auto = ScrollbarGutter._('auto');
  static const stable = ScrollbarGutter._('stable');
  static const stableBothEdges = ScrollbarGutter._('stable both-edges');
  static const inherit = ScrollbarGutter._('inherit');
  static const initial = ScrollbarGutter._('initial');
  static const unset = ScrollbarGutter._('unset');
  static const revert = ScrollbarGutter._('revert');
  static const revertLayer = ScrollbarGutter._('revert-layer');
}
