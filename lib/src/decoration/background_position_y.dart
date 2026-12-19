part of '../decoration.dart';

final class BackgroundPositionY extends PageDecorationValue {
  const BackgroundPositionY._(super.value) : super._();
  static const center = BackgroundPositionY._('center');
  static const top = BackgroundPositionY._('top');
  static const bottom = BackgroundPositionY._('bottom');
  static const yStart = BackgroundPositionY._('y-start');
  static const yEnd = BackgroundPositionY._('y-end');
  static const inherit = BackgroundPositionY._('inherit');
  static const initial = BackgroundPositionY._('initial');
  static const unset = BackgroundPositionY._('unset');
  static const revert = BackgroundPositionY._('revert');
  static const revertLayer = BackgroundPositionY._('revert-layer');

  factory BackgroundPositionY.px(num value) =>
      BackgroundPositionY._('${_cssNumber(value)}px');
  factory BackgroundPositionY.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BackgroundPositionY.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BackgroundPositionY.percent(num value) =>
      BackgroundPositionY._('${_cssNumber(value)}%');

  factory BackgroundPositionY.em(num value) =>
      BackgroundPositionY._('${_cssNumber(value)}em');

  factory BackgroundPositionY.rem(num value) =>
      BackgroundPositionY._('${_cssNumber(value)}rem');

  factory BackgroundPositionY.vw(num value) =>
      BackgroundPositionY._('${_cssNumber(value)}vw');

  factory BackgroundPositionY.vh(num value) =>
      BackgroundPositionY._('${_cssNumber(value)}vh');

  factory BackgroundPositionY.dvw(num value) =>
      BackgroundPositionY._('${_cssNumber(value)}dvw');

  factory BackgroundPositionY.dvh(num value) =>
      BackgroundPositionY._('${_cssNumber(value)}dvh');

  factory BackgroundPositionY.vmin(num value) =>
      BackgroundPositionY._('${_cssNumber(value)}vmin');

  factory BackgroundPositionY.vmax(num value) =>
      BackgroundPositionY._('${_cssNumber(value)}vmax');

  factory BackgroundPositionY.ch(num value) =>
      BackgroundPositionY._('${_cssNumber(value)}ch');

  factory BackgroundPositionY.pt(num value) =>
      BackgroundPositionY._('${_cssNumber(value)}pt');
}
