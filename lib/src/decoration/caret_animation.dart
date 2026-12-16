part of '../decoration.dart';

final class CaretAnimation extends PageDecorationValue {
  const CaretAnimation._(super.value) : super._();
  static const auto = CaretAnimation._('auto');
  static const manual = CaretAnimation._('manual');
  static const inherit = CaretAnimation._('inherit');
  static const initial = CaretAnimation._('initial');
  static const unset = CaretAnimation._('unset');
  static const revert = CaretAnimation._('revert');
  static const revertLayer = CaretAnimation._('revert-layer');
}
