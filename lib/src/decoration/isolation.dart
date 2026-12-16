part of '../decoration.dart';

final class Isolation extends PageDecorationValue {
  const Isolation._(super.value) : super._();
  static const auto = Isolation._('auto');
  static const isolate = Isolation._('isolate');
  static const inherit = Isolation._('inherit');
  static const initial = Isolation._('initial');
  static const unset = Isolation._('unset');
  static const revert = Isolation._('revert');
  static const revertLayer = Isolation._('revert-layer');
}
