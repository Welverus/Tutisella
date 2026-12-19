part of '../decoration.dart';

final class ScrollPaddingRight extends PageDecorationValue {
  const ScrollPaddingRight._(super.value) : super._();
  static const auto = ScrollPaddingRight._('auto');
  static const inherit = ScrollPaddingRight._('inherit');
  static const initial = ScrollPaddingRight._('initial');
  static const unset = ScrollPaddingRight._('unset');
  static const revert = ScrollPaddingRight._('revert');
  static const revertLayer = ScrollPaddingRight._('revert-layer');

  factory ScrollPaddingRight.px(num value) =>
      ScrollPaddingRight._('${_cssNumber(value)}px');
  factory ScrollPaddingRight.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ScrollPaddingRight.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ScrollPaddingRight.percent(num value) =>
      ScrollPaddingRight._('${_cssNumber(value)}%');

  factory ScrollPaddingRight.em(num value) =>
      ScrollPaddingRight._('${_cssNumber(value)}em');

  factory ScrollPaddingRight.rem(num value) =>
      ScrollPaddingRight._('${_cssNumber(value)}rem');

  factory ScrollPaddingRight.vw(num value) =>
      ScrollPaddingRight._('${_cssNumber(value)}vw');

  factory ScrollPaddingRight.vh(num value) =>
      ScrollPaddingRight._('${_cssNumber(value)}vh');

  factory ScrollPaddingRight.dvw(num value) =>
      ScrollPaddingRight._('${_cssNumber(value)}dvw');

  factory ScrollPaddingRight.dvh(num value) =>
      ScrollPaddingRight._('${_cssNumber(value)}dvh');

  factory ScrollPaddingRight.vmin(num value) =>
      ScrollPaddingRight._('${_cssNumber(value)}vmin');

  factory ScrollPaddingRight.vmax(num value) =>
      ScrollPaddingRight._('${_cssNumber(value)}vmax');

  factory ScrollPaddingRight.ch(num value) =>
      ScrollPaddingRight._('${_cssNumber(value)}ch');

  factory ScrollPaddingRight.pt(num value) =>
      ScrollPaddingRight._('${_cssNumber(value)}pt');
}
