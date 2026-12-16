part of '../decoration.dart';

final class WrapInside extends PageDecorationValue {
  const WrapInside._(super.value) : super._();
  static const auto = WrapInside._('auto');
  static const avoid = WrapInside._('avoid');
  static const inherit = WrapInside._('inherit');
  static const initial = WrapInside._('initial');
  static const unset = WrapInside._('unset');
  static const revert = WrapInside._('revert');
  static const revertLayer = WrapInside._('revert-layer');
}
