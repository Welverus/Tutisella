part of '../decoration.dart';

final class Orphans extends PageDecorationValue {
  const Orphans._(super.value) : super._();
  static const inherit = Orphans._('inherit');
  static const initial = Orphans._('initial');
  static const unset = Orphans._('unset');
  static const revert = Orphans._('revert');
  static const revertLayer = Orphans._('revert-layer');

  factory Orphans.number(int value) =>
      Orphans._(_cssNumber(value, integer: true));
}
