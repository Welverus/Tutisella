part of '../decoration.dart';

final class PositionAnchor extends PageDecorationValue {
  const PositionAnchor._(super.value) : super._();
  static const auto = PositionAnchor._('auto');
  static const none = PositionAnchor._('none');
  static const inherit = PositionAnchor._('inherit');
  static const initial = PositionAnchor._('initial');
  static const unset = PositionAnchor._('unset');
  static const revert = PositionAnchor._('revert');
  static const revertLayer = PositionAnchor._('revert-layer');
}
