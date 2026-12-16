part of '../decoration.dart';

final class ScrollBehavior extends PageDecorationValue {
  const ScrollBehavior._(super.value) : super._();
  static const auto = ScrollBehavior._('auto');
  static const smooth = ScrollBehavior._('smooth');
  static const inherit = ScrollBehavior._('inherit');
  static const initial = ScrollBehavior._('initial');
  static const unset = ScrollBehavior._('unset');
  static const revert = ScrollBehavior._('revert');
  static const revertLayer = ScrollBehavior._('revert-layer');
}
