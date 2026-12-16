part of '../decoration.dart';

final class Position extends PageDecorationValue {
  const Position._(super.value) : super._();
  static const static = Position._('static');
  static const relative = Position._('relative');
  static const absolute = Position._('absolute');
  static const sticky = Position._('sticky');
  static const fixed = Position._('fixed');
  static const inherit = Position._('inherit');
  static const initial = Position._('initial');
  static const unset = Position._('unset');
  static const revert = Position._('revert');
  static const revertLayer = Position._('revert-layer');
}
