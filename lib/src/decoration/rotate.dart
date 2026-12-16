part of '../decoration.dart';

final class Rotate extends PageDecorationValue {
  const Rotate._(super.value) : super._();
  static const none = Rotate._('none');
  static const inherit = Rotate._('inherit');
  static const initial = Rotate._('initial');
  static const unset = Rotate._('unset');
  static const revert = Rotate._('revert');
  static const revertLayer = Rotate._('revert-layer');

  factory Rotate.degrees(num value) => Rotate._('${_cssNumber(value)}deg');

  factory Rotate.radians(num value) => Rotate._('${_cssNumber(value)}rad');

  factory Rotate.turns(num value) => Rotate._('${_cssNumber(value)}turn');
}
