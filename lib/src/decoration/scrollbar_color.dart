part of '../decoration.dart';

final class ScrollbarColor extends PageDecorationValue {
  const ScrollbarColor._(super.value) : super._();
  static const auto = ScrollbarColor._('auto');
  static const inherit = ScrollbarColor._('inherit');
  static const initial = ScrollbarColor._('initial');
  static const unset = ScrollbarColor._('unset');
  static const revert = ScrollbarColor._('revert');
  static const revertLayer = ScrollbarColor._('revert-layer');
}
