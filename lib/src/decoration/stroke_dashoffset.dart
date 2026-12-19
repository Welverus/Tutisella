part of '../decoration.dart';

final class StrokeDashoffset extends PageDecorationValue {
  const StrokeDashoffset._(super.value) : super._();
  static const inherit = StrokeDashoffset._('inherit');
  static const initial = StrokeDashoffset._('initial');
  static const unset = StrokeDashoffset._('unset');
  static const revert = StrokeDashoffset._('revert');
  static const revertLayer = StrokeDashoffset._('revert-layer');

  factory StrokeDashoffset.number(num value) =>
      StrokeDashoffset._(_cssNumber(value));

  factory StrokeDashoffset.px(num value) =>
      StrokeDashoffset._('${_cssNumber(value)}px');
  factory StrokeDashoffset.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      StrokeDashoffset.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory StrokeDashoffset.percent(num value) =>
      StrokeDashoffset._('${_cssNumber(value)}%');

  factory StrokeDashoffset.em(num value) =>
      StrokeDashoffset._('${_cssNumber(value)}em');

  factory StrokeDashoffset.rem(num value) =>
      StrokeDashoffset._('${_cssNumber(value)}rem');

  factory StrokeDashoffset.vw(num value) =>
      StrokeDashoffset._('${_cssNumber(value)}vw');

  factory StrokeDashoffset.vh(num value) =>
      StrokeDashoffset._('${_cssNumber(value)}vh');

  factory StrokeDashoffset.dvw(num value) =>
      StrokeDashoffset._('${_cssNumber(value)}dvw');

  factory StrokeDashoffset.dvh(num value) =>
      StrokeDashoffset._('${_cssNumber(value)}dvh');

  factory StrokeDashoffset.vmin(num value) =>
      StrokeDashoffset._('${_cssNumber(value)}vmin');

  factory StrokeDashoffset.vmax(num value) =>
      StrokeDashoffset._('${_cssNumber(value)}vmax');

  factory StrokeDashoffset.ch(num value) =>
      StrokeDashoffset._('${_cssNumber(value)}ch');

  factory StrokeDashoffset.pt(num value) =>
      StrokeDashoffset._('${_cssNumber(value)}pt');
}
