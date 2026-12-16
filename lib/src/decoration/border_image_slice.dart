part of '../decoration.dart';

final class BorderImageSlice extends PageDecorationValue {
  const BorderImageSlice._(super.value) : super._();
  static const inherit = BorderImageSlice._('inherit');
  static const initial = BorderImageSlice._('initial');
  static const unset = BorderImageSlice._('unset');
  static const revert = BorderImageSlice._('revert');
  static const revertLayer = BorderImageSlice._('revert-layer');

  factory BorderImageSlice.number(num value) =>
      BorderImageSlice._(_cssNumber(value, min: 0));

  factory BorderImageSlice.percent(num value) =>
      BorderImageSlice._('${_cssNumber(value, min: 0)}%');
}
