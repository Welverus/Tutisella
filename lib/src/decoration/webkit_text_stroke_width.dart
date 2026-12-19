part of '../decoration.dart';

final class WebkitTextStrokeWidth extends PageDecorationValue {
  const WebkitTextStrokeWidth._(super.value) : super._();
  static const inherit = WebkitTextStrokeWidth._('inherit');
  static const initial = WebkitTextStrokeWidth._('initial');
  static const unset = WebkitTextStrokeWidth._('unset');
  static const revert = WebkitTextStrokeWidth._('revert');
  static const revertLayer = WebkitTextStrokeWidth._('revert-layer');

  factory WebkitTextStrokeWidth.px(num value) =>
      WebkitTextStrokeWidth._('${_cssNumber(value)}px');
  factory WebkitTextStrokeWidth.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      WebkitTextStrokeWidth.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory WebkitTextStrokeWidth.em(num value) =>
      WebkitTextStrokeWidth._('${_cssNumber(value)}em');

  factory WebkitTextStrokeWidth.rem(num value) =>
      WebkitTextStrokeWidth._('${_cssNumber(value)}rem');

  factory WebkitTextStrokeWidth.vw(num value) =>
      WebkitTextStrokeWidth._('${_cssNumber(value)}vw');

  factory WebkitTextStrokeWidth.vh(num value) =>
      WebkitTextStrokeWidth._('${_cssNumber(value)}vh');

  factory WebkitTextStrokeWidth.dvw(num value) =>
      WebkitTextStrokeWidth._('${_cssNumber(value)}dvw');

  factory WebkitTextStrokeWidth.dvh(num value) =>
      WebkitTextStrokeWidth._('${_cssNumber(value)}dvh');

  factory WebkitTextStrokeWidth.vmin(num value) =>
      WebkitTextStrokeWidth._('${_cssNumber(value)}vmin');

  factory WebkitTextStrokeWidth.vmax(num value) =>
      WebkitTextStrokeWidth._('${_cssNumber(value)}vmax');

  factory WebkitTextStrokeWidth.ch(num value) =>
      WebkitTextStrokeWidth._('${_cssNumber(value)}ch');

  factory WebkitTextStrokeWidth.pt(num value) =>
      WebkitTextStrokeWidth._('${_cssNumber(value)}pt');
}
