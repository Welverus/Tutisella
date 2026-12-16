part of '../decoration.dart';

final class VectorEffect extends PageDecorationValue {
  const VectorEffect._(super.value) : super._();
  static const none = VectorEffect._('none');
  static const nonScalingStroke = VectorEffect._('non-scaling-stroke');
  static const nonScalingSize = VectorEffect._('non-scaling-size');
  static const nonRotation = VectorEffect._('non-rotation');
  static const fixedPosition = VectorEffect._('fixed-position');
  static const inherit = VectorEffect._('inherit');
  static const initial = VectorEffect._('initial');
  static const unset = VectorEffect._('unset');
  static const revert = VectorEffect._('revert');
  static const revertLayer = VectorEffect._('revert-layer');
}
