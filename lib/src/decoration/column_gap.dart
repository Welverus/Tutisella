part of '../decoration.dart';

final class ColumnGap extends PageDecorationValue {
  const ColumnGap._(super.value) : super._();
  static const normal = ColumnGap._('normal');
  static const inherit = ColumnGap._('inherit');
  static const initial = ColumnGap._('initial');
  static const unset = ColumnGap._('unset');
  static const revert = ColumnGap._('revert');
  static const revertLayer = ColumnGap._('revert-layer');

  factory ColumnGap.px(num value) => ColumnGap._('${_cssNumber(value)}px');
  factory ColumnGap.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ColumnGap.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ColumnGap.percent(num value) => ColumnGap._('${_cssNumber(value)}%');

  factory ColumnGap.em(num value) => ColumnGap._('${_cssNumber(value)}em');

  factory ColumnGap.rem(num value) => ColumnGap._('${_cssNumber(value)}rem');

  factory ColumnGap.vw(num value) => ColumnGap._('${_cssNumber(value)}vw');

  factory ColumnGap.vh(num value) => ColumnGap._('${_cssNumber(value)}vh');

  factory ColumnGap.dvw(num value) => ColumnGap._('${_cssNumber(value)}dvw');

  factory ColumnGap.dvh(num value) => ColumnGap._('${_cssNumber(value)}dvh');

  factory ColumnGap.vmin(num value) => ColumnGap._('${_cssNumber(value)}vmin');

  factory ColumnGap.vmax(num value) => ColumnGap._('${_cssNumber(value)}vmax');

  factory ColumnGap.ch(num value) => ColumnGap._('${_cssNumber(value)}ch');

  factory ColumnGap.pt(num value) => ColumnGap._('${_cssNumber(value)}pt');
}
