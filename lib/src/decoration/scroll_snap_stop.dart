part of '../decoration.dart';

final class ScrollSnapStop extends PageDecorationValue {
  const ScrollSnapStop._(super.value) : super._();
  static const normal = ScrollSnapStop._('normal');
  static const always = ScrollSnapStop._('always');
  static const inherit = ScrollSnapStop._('inherit');
  static const initial = ScrollSnapStop._('initial');
  static const unset = ScrollSnapStop._('unset');
  static const revert = ScrollSnapStop._('revert');
  static const revertLayer = ScrollSnapStop._('revert-layer');
}
