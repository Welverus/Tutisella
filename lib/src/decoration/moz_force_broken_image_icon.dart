part of '../decoration.dart';

final class MozForceBrokenImageIcon extends PageDecorationValue {
  const MozForceBrokenImageIcon._(super.value) : super._();
  static const inherit = MozForceBrokenImageIcon._('inherit');
  static const initial = MozForceBrokenImageIcon._('initial');
  static const unset = MozForceBrokenImageIcon._('unset');
  static const revert = MozForceBrokenImageIcon._('revert');
  static const revertLayer = MozForceBrokenImageIcon._('revert-layer');

  factory MozForceBrokenImageIcon.number(int value) =>
      MozForceBrokenImageIcon._(_cssNumber(value, min: 0, integer: true));
}
