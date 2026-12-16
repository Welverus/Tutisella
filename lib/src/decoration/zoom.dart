part of '../decoration.dart';

final class Zoom extends PageDecorationValue {
  const Zoom._(super.value) : super._();
  static const normal = Zoom._('normal');
  static const reset = Zoom._('reset');
  static const inherit = Zoom._('inherit');
  static const initial = Zoom._('initial');
  static const unset = Zoom._('unset');
  static const revert = Zoom._('revert');
  static const revertLayer = Zoom._('revert-layer');

  factory Zoom.number(num value) => Zoom._(_cssNumber(value, min: 0));

  factory Zoom.percent(num value) => Zoom._('${_cssNumber(value, min: 0)}%');
}
