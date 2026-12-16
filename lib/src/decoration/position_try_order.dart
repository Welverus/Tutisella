part of '../decoration.dart';

final class PositionTryOrder extends PageDecorationValue {
  const PositionTryOrder._(super.value) : super._();
  static const normal = PositionTryOrder._('normal');
  static const mostWidth = PositionTryOrder._('most-width');
  static const mostHeight = PositionTryOrder._('most-height');
  static const mostBlockSize = PositionTryOrder._('most-block-size');
  static const mostInlineSize = PositionTryOrder._('most-inline-size');
  static const inherit = PositionTryOrder._('inherit');
  static const initial = PositionTryOrder._('initial');
  static const unset = PositionTryOrder._('unset');
  static const revert = PositionTryOrder._('revert');
  static const revertLayer = PositionTryOrder._('revert-layer');
}
