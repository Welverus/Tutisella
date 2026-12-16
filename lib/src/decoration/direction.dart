part of '../decoration.dart';

final class Direction extends PageDecorationValue {
  const Direction._(super.value) : super._();
  static const ltr = Direction._('ltr');
  static const rtl = Direction._('rtl');
  static const inherit = Direction._('inherit');
  static const initial = Direction._('initial');
  static const unset = Direction._('unset');
  static const revert = Direction._('revert');
  static const revertLayer = Direction._('revert-layer');
}
