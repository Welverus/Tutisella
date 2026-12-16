part of '../decoration.dart';

final class Overlay extends PageDecorationValue {
  const Overlay._(super.value) : super._();
  static const none = Overlay._('none');
  static const auto = Overlay._('auto');
  static const inherit = Overlay._('inherit');
  static const initial = Overlay._('initial');
  static const unset = Overlay._('unset');
  static const revert = Overlay._('revert');
  static const revertLayer = Overlay._('revert-layer');
}
