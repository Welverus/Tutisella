part of '../decoration.dart';

final class MaskBorderSlice extends PageDecorationValue {
  const MaskBorderSlice._(super.value) : super._();
  static const inherit = MaskBorderSlice._('inherit');
  static const initial = MaskBorderSlice._('initial');
  static const unset = MaskBorderSlice._('unset');
  static const revert = MaskBorderSlice._('revert');
  static const revertLayer = MaskBorderSlice._('revert-layer');

  factory MaskBorderSlice.number(num value) =>
      MaskBorderSlice._(_cssNumber(value));

  factory MaskBorderSlice.percent(num value) =>
      MaskBorderSlice._('${_cssNumber(value)}%');
}
