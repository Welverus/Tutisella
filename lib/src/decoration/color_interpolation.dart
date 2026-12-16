part of '../decoration.dart';

final class ColorInterpolation extends PageDecorationValue {
  const ColorInterpolation._(super.value) : super._();
  static const auto = ColorInterpolation._('auto');
  static const sRGB = ColorInterpolation._('sRGB');
  static const linearRGB = ColorInterpolation._('linearRGB');
  static const srgb = ColorInterpolation._('srgb');
  static const inherit = ColorInterpolation._('inherit');
  static const initial = ColorInterpolation._('initial');
  static const unset = ColorInterpolation._('unset');
  static const revert = ColorInterpolation._('revert');
  static const revertLayer = ColorInterpolation._('revert-layer');
}
