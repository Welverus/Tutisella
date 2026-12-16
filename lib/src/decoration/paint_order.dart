part of '../decoration.dart';

final class PaintOrder extends PageDecorationValue {
  const PaintOrder._(super.value) : super._();
  static const normal = PaintOrder._('normal');
  static const fill = PaintOrder._('fill');
  static const stroke = PaintOrder._('stroke');
  static const markers = PaintOrder._('markers');
  static const fillStroke = PaintOrder._('fill stroke');
  static const strokeFill = PaintOrder._('stroke fill');
  static const inherit = PaintOrder._('inherit');
  static const initial = PaintOrder._('initial');
  static const unset = PaintOrder._('unset');
  static const revert = PaintOrder._('revert');
  static const revertLayer = PaintOrder._('revert-layer');
}
