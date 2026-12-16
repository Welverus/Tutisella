part of '../decoration.dart';

final class OverflowY extends PageDecorationValue {
  const OverflowY._(super.value) : super._();
  static const visible = OverflowY._('visible');
  static const hidden = OverflowY._('hidden');
  static const clip = OverflowY._('clip');
  static const scroll = OverflowY._('scroll');
  static const auto = OverflowY._('auto');
  static const overlay = OverflowY._('overlay');
  static const inherit = OverflowY._('inherit');
  static const initial = OverflowY._('initial');
  static const unset = OverflowY._('unset');
  static const revert = OverflowY._('revert');
  static const revertLayer = OverflowY._('revert-layer');
}
