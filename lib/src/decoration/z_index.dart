part of '../decoration.dart';

final class ZIndex extends PageDecorationValue {
  const ZIndex._(super.value) : super._();
  static const auto = ZIndex._('auto');
  static const inherit = ZIndex._('inherit');
  static const initial = ZIndex._('initial');
  static const unset = ZIndex._('unset');
  static const revert = ZIndex._('revert');
  static const revertLayer = ZIndex._('revert-layer');

  factory ZIndex.number(int value) =>
      ZIndex._(_cssNumber(value, integer: true));
}
