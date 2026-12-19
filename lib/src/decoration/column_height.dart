part of '../decoration.dart';

final class ColumnHeight extends PageDecorationValue {
  const ColumnHeight._(super.value) : super._();
  static const auto = ColumnHeight._('auto');
  static const inherit = ColumnHeight._('inherit');
  static const initial = ColumnHeight._('initial');
  static const unset = ColumnHeight._('unset');
  static const revert = ColumnHeight._('revert');
  static const revertLayer = ColumnHeight._('revert-layer');

  factory ColumnHeight.px(num value) =>
      ColumnHeight._('${_cssNumber(value, min: 0)}px');
  factory ColumnHeight.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ColumnHeight.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ColumnHeight.em(num value) =>
      ColumnHeight._('${_cssNumber(value, min: 0)}em');

  factory ColumnHeight.rem(num value) =>
      ColumnHeight._('${_cssNumber(value, min: 0)}rem');

  factory ColumnHeight.vw(num value) =>
      ColumnHeight._('${_cssNumber(value, min: 0)}vw');

  factory ColumnHeight.vh(num value) =>
      ColumnHeight._('${_cssNumber(value, min: 0)}vh');

  factory ColumnHeight.dvw(num value) =>
      ColumnHeight._('${_cssNumber(value, min: 0)}dvw');

  factory ColumnHeight.dvh(num value) =>
      ColumnHeight._('${_cssNumber(value, min: 0)}dvh');

  factory ColumnHeight.vmin(num value) =>
      ColumnHeight._('${_cssNumber(value, min: 0)}vmin');

  factory ColumnHeight.vmax(num value) =>
      ColumnHeight._('${_cssNumber(value, min: 0)}vmax');

  factory ColumnHeight.ch(num value) =>
      ColumnHeight._('${_cssNumber(value, min: 0)}ch');

  factory ColumnHeight.pt(num value) =>
      ColumnHeight._('${_cssNumber(value, min: 0)}pt');
}
