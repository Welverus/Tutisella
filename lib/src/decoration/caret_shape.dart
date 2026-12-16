part of '../decoration.dart';

final class CaretShape extends PageDecorationValue {
  const CaretShape._(super.value) : super._();
  static const auto = CaretShape._('auto');
  static const bar = CaretShape._('bar');
  static const block = CaretShape._('block');
  static const underscore = CaretShape._('underscore');
  static const inherit = CaretShape._('inherit');
  static const initial = CaretShape._('initial');
  static const unset = CaretShape._('unset');
  static const revert = CaretShape._('revert');
  static const revertLayer = CaretShape._('revert-layer');
}
