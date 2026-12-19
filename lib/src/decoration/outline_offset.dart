part of '../decoration.dart';

final class OutlineOffset extends PageDecorationValue {
  const OutlineOffset._(super.value) : super._();
  static const inherit = OutlineOffset._('inherit');
  static const initial = OutlineOffset._('initial');
  static const unset = OutlineOffset._('unset');
  static const revert = OutlineOffset._('revert');
  static const revertLayer = OutlineOffset._('revert-layer');

  factory OutlineOffset.px(num value) =>
      OutlineOffset._('${_cssNumber(value)}px');
  factory OutlineOffset.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      OutlineOffset.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory OutlineOffset.em(num value) =>
      OutlineOffset._('${_cssNumber(value)}em');

  factory OutlineOffset.rem(num value) =>
      OutlineOffset._('${_cssNumber(value)}rem');

  factory OutlineOffset.vw(num value) =>
      OutlineOffset._('${_cssNumber(value)}vw');

  factory OutlineOffset.vh(num value) =>
      OutlineOffset._('${_cssNumber(value)}vh');

  factory OutlineOffset.dvw(num value) =>
      OutlineOffset._('${_cssNumber(value)}dvw');

  factory OutlineOffset.dvh(num value) =>
      OutlineOffset._('${_cssNumber(value)}dvh');

  factory OutlineOffset.vmin(num value) =>
      OutlineOffset._('${_cssNumber(value)}vmin');

  factory OutlineOffset.vmax(num value) =>
      OutlineOffset._('${_cssNumber(value)}vmax');

  factory OutlineOffset.ch(num value) =>
      OutlineOffset._('${_cssNumber(value)}ch');

  factory OutlineOffset.pt(num value) =>
      OutlineOffset._('${_cssNumber(value)}pt');
}
