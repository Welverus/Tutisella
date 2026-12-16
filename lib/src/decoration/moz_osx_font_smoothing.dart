part of '../decoration.dart';

final class MozOsxFontSmoothing extends PageDecorationValue {
  const MozOsxFontSmoothing._(super.value) : super._();
  static const auto = MozOsxFontSmoothing._('auto');
  static const grayscale = MozOsxFontSmoothing._('grayscale');
  static const inherit = MozOsxFontSmoothing._('inherit');
  static const initial = MozOsxFontSmoothing._('initial');
  static const unset = MozOsxFontSmoothing._('unset');
  static const revert = MozOsxFontSmoothing._('revert');
  static const revertLayer = MozOsxFontSmoothing._('revert-layer');
}
