part of '../decoration.dart';

final class ColorInterpolationFilters extends PageDecorationValue {
  const ColorInterpolationFilters._(super.value) : super._();
  static const auto = ColorInterpolationFilters._('auto');
  static const sRGB = ColorInterpolationFilters._('sRGB');
  static const linearRGB = ColorInterpolationFilters._('linearRGB');
  static const inherit = ColorInterpolationFilters._('inherit');
  static const initial = ColorInterpolationFilters._('initial');
  static const unset = ColorInterpolationFilters._('unset');
  static const revert = ColorInterpolationFilters._('revert');
  static const revertLayer = ColorInterpolationFilters._('revert-layer');
}
