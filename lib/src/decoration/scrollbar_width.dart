part of '../decoration.dart';

final class ScrollbarWidth extends PageDecorationValue {
  const ScrollbarWidth._(super.value) : super._();
  static const auto = ScrollbarWidth._('auto');
  static const thin = ScrollbarWidth._('thin');
  static const none = ScrollbarWidth._('none');
  static const inherit = ScrollbarWidth._('inherit');
  static const initial = ScrollbarWidth._('initial');
  static const unset = ScrollbarWidth._('unset');
  static const revert = ScrollbarWidth._('revert');
  static const revertLayer = ScrollbarWidth._('revert-layer');
}
