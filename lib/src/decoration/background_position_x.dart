part of '../decoration.dart';

final class BackgroundPositionX extends PageDecorationValue {
  const BackgroundPositionX._(super.value) : super._();
  static const center = BackgroundPositionX._('center');
  static const left = BackgroundPositionX._('left');
  static const right = BackgroundPositionX._('right');
  static const xStart = BackgroundPositionX._('x-start');
  static const xEnd = BackgroundPositionX._('x-end');
  static const inherit = BackgroundPositionX._('inherit');
  static const initial = BackgroundPositionX._('initial');
  static const unset = BackgroundPositionX._('unset');
  static const revert = BackgroundPositionX._('revert');
  static const revertLayer = BackgroundPositionX._('revert-layer');

  factory BackgroundPositionX.px(num value) =>
      BackgroundPositionX._('${_cssNumber(value)}px');
  factory BackgroundPositionX.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BackgroundPositionX.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BackgroundPositionX.percent(num value) =>
      BackgroundPositionX._('${_cssNumber(value)}%');

  factory BackgroundPositionX.em(num value) =>
      BackgroundPositionX._('${_cssNumber(value)}em');

  factory BackgroundPositionX.rem(num value) =>
      BackgroundPositionX._('${_cssNumber(value)}rem');

  factory BackgroundPositionX.vw(num value) =>
      BackgroundPositionX._('${_cssNumber(value)}vw');

  factory BackgroundPositionX.vh(num value) =>
      BackgroundPositionX._('${_cssNumber(value)}vh');

  factory BackgroundPositionX.dvw(num value) =>
      BackgroundPositionX._('${_cssNumber(value)}dvw');

  factory BackgroundPositionX.dvh(num value) =>
      BackgroundPositionX._('${_cssNumber(value)}dvh');

  factory BackgroundPositionX.vmin(num value) =>
      BackgroundPositionX._('${_cssNumber(value)}vmin');

  factory BackgroundPositionX.vmax(num value) =>
      BackgroundPositionX._('${_cssNumber(value)}vmax');

  factory BackgroundPositionX.ch(num value) =>
      BackgroundPositionX._('${_cssNumber(value)}ch');

  factory BackgroundPositionX.pt(num value) =>
      BackgroundPositionX._('${_cssNumber(value)}pt');
}
