part of '../decoration.dart';

final class LineClamp extends PageDecorationValue {
  const LineClamp._(super.value) : super._();
  static const none = LineClamp._('none');
  static const inherit = LineClamp._('inherit');
  static const initial = LineClamp._('initial');
  static const unset = LineClamp._('unset');
  static const revert = LineClamp._('revert');
  static const revertLayer = LineClamp._('revert-layer');

  factory LineClamp.number(int value) =>
      LineClamp._(_cssNumber(value, integer: true));
}
