part of '../decoration.dart';

final class OverflowInline extends PageDecorationValue {
  const OverflowInline._(super.value) : super._();
  static const visible = OverflowInline._('visible');
  static const hidden = OverflowInline._('hidden');
  static const clip = OverflowInline._('clip');
  static const scroll = OverflowInline._('scroll');
  static const auto = OverflowInline._('auto');
  static const overlay = OverflowInline._('overlay');
  static const inherit = OverflowInline._('inherit');
  static const initial = OverflowInline._('initial');
  static const unset = OverflowInline._('unset');
  static const revert = OverflowInline._('revert');
  static const revertLayer = OverflowInline._('revert-layer');
}
