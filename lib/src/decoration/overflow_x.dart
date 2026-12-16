part of '../decoration.dart';

final class OverflowX extends PageDecorationValue {
  const OverflowX._(super.value) : super._();
  static const visible = OverflowX._('visible');
  static const hidden = OverflowX._('hidden');
  static const clip = OverflowX._('clip');
  static const scroll = OverflowX._('scroll');
  static const auto = OverflowX._('auto');
  static const overlay = OverflowX._('overlay');
  static const inherit = OverflowX._('inherit');
  static const initial = OverflowX._('initial');
  static const unset = OverflowX._('unset');
  static const revert = OverflowX._('revert');
  static const revertLayer = OverflowX._('revert-layer');
}
