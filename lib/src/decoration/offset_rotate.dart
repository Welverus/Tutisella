part of '../decoration.dart';

final class OffsetRotate extends PageDecorationValue {
  const OffsetRotate._(super.value) : super._();
  static const auto = OffsetRotate._('auto');
  static const reverse = OffsetRotate._('reverse');
  static const inherit = OffsetRotate._('inherit');
  static const initial = OffsetRotate._('initial');
  static const unset = OffsetRotate._('unset');
  static const revert = OffsetRotate._('revert');
  static const revertLayer = OffsetRotate._('revert-layer');

  factory OffsetRotate.degrees(num value) =>
      OffsetRotate._('${_cssNumber(value)}deg');

  factory OffsetRotate.radians(num value) =>
      OffsetRotate._('${_cssNumber(value)}rad');

  factory OffsetRotate.turns(num value) =>
      OffsetRotate._('${_cssNumber(value)}turn');
}
