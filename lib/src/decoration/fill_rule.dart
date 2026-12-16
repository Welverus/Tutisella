part of '../decoration.dart';

final class FillRule extends PageDecorationValue {
  const FillRule._(super.value) : super._();
  static const nonzero = FillRule._('nonzero');
  static const evenodd = FillRule._('evenodd');
  static const inherit = FillRule._('inherit');
  static const initial = FillRule._('initial');
  static const unset = FillRule._('unset');
  static const revert = FillRule._('revert');
  static const revertLayer = FillRule._('revert-layer');
}
