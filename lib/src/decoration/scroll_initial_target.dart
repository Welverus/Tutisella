part of '../decoration.dart';

final class ScrollInitialTarget extends PageDecorationValue {
  const ScrollInitialTarget._(super.value) : super._();
  static const none = ScrollInitialTarget._('none');
  static const nearest = ScrollInitialTarget._('nearest');
  static const inherit = ScrollInitialTarget._('inherit');
  static const initial = ScrollInitialTarget._('initial');
  static const unset = ScrollInitialTarget._('unset');
  static const revert = ScrollInitialTarget._('revert');
  static const revertLayer = ScrollInitialTarget._('revert-layer');
}
