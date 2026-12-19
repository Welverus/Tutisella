part of '../decoration.dart';

final class BorderStartEndRadius extends PageDecorationValue {
  const BorderStartEndRadius._(super.value) : super._();
  static const inherit = BorderStartEndRadius._('inherit');
  static const initial = BorderStartEndRadius._('initial');
  static const unset = BorderStartEndRadius._('unset');
  static const revert = BorderStartEndRadius._('revert');
  static const revertLayer = BorderStartEndRadius._('revert-layer');

  factory BorderStartEndRadius.px(num value) =>
      BorderStartEndRadius._('${_cssNumber(value, min: 0)}px');
  factory BorderStartEndRadius.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BorderStartEndRadius.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BorderStartEndRadius.percent(num value) =>
      BorderStartEndRadius._('${_cssNumber(value, min: 0)}%');

  factory BorderStartEndRadius.em(num value) =>
      BorderStartEndRadius._('${_cssNumber(value, min: 0)}em');

  factory BorderStartEndRadius.rem(num value) =>
      BorderStartEndRadius._('${_cssNumber(value, min: 0)}rem');

  factory BorderStartEndRadius.vw(num value) =>
      BorderStartEndRadius._('${_cssNumber(value, min: 0)}vw');

  factory BorderStartEndRadius.vh(num value) =>
      BorderStartEndRadius._('${_cssNumber(value, min: 0)}vh');

  factory BorderStartEndRadius.dvw(num value) =>
      BorderStartEndRadius._('${_cssNumber(value, min: 0)}dvw');

  factory BorderStartEndRadius.dvh(num value) =>
      BorderStartEndRadius._('${_cssNumber(value, min: 0)}dvh');

  factory BorderStartEndRadius.vmin(num value) =>
      BorderStartEndRadius._('${_cssNumber(value, min: 0)}vmin');

  factory BorderStartEndRadius.vmax(num value) =>
      BorderStartEndRadius._('${_cssNumber(value, min: 0)}vmax');

  factory BorderStartEndRadius.ch(num value) =>
      BorderStartEndRadius._('${_cssNumber(value, min: 0)}ch');

  factory BorderStartEndRadius.pt(num value) =>
      BorderStartEndRadius._('${_cssNumber(value, min: 0)}pt');
}
