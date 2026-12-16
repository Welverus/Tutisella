part of '../decoration.dart';

final class PositionVisibility extends PageDecorationValue {
  const PositionVisibility._(super.value) : super._();
  static const always = PositionVisibility._('always');
  static const anchorsValid = PositionVisibility._('anchors-valid');
  static const anchorsVisible = PositionVisibility._('anchors-visible');
  static const noOverflow = PositionVisibility._('no-overflow');
  static const inherit = PositionVisibility._('inherit');
  static const initial = PositionVisibility._('initial');
  static const unset = PositionVisibility._('unset');
  static const revert = PositionVisibility._('revert');
  static const revertLayer = PositionVisibility._('revert-layer');
}
