part of '../decoration.dart';

final class ScrollPaddingBlockStart extends PageDecorationValue {
  const ScrollPaddingBlockStart._(super.value) : super._();
  static const auto = ScrollPaddingBlockStart._('auto');
  static const inherit = ScrollPaddingBlockStart._('inherit');
  static const initial = ScrollPaddingBlockStart._('initial');
  static const unset = ScrollPaddingBlockStart._('unset');
  static const revert = ScrollPaddingBlockStart._('revert');
  static const revertLayer = ScrollPaddingBlockStart._('revert-layer');

  factory ScrollPaddingBlockStart.px(num value) =>
      ScrollPaddingBlockStart._('${_cssNumber(value)}px');
  factory ScrollPaddingBlockStart.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ScrollPaddingBlockStart.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ScrollPaddingBlockStart.percent(num value) =>
      ScrollPaddingBlockStart._('${_cssNumber(value)}%');

  factory ScrollPaddingBlockStart.em(num value) =>
      ScrollPaddingBlockStart._('${_cssNumber(value)}em');

  factory ScrollPaddingBlockStart.rem(num value) =>
      ScrollPaddingBlockStart._('${_cssNumber(value)}rem');

  factory ScrollPaddingBlockStart.vw(num value) =>
      ScrollPaddingBlockStart._('${_cssNumber(value)}vw');

  factory ScrollPaddingBlockStart.vh(num value) =>
      ScrollPaddingBlockStart._('${_cssNumber(value)}vh');

  factory ScrollPaddingBlockStart.dvw(num value) =>
      ScrollPaddingBlockStart._('${_cssNumber(value)}dvw');

  factory ScrollPaddingBlockStart.dvh(num value) =>
      ScrollPaddingBlockStart._('${_cssNumber(value)}dvh');

  factory ScrollPaddingBlockStart.vmin(num value) =>
      ScrollPaddingBlockStart._('${_cssNumber(value)}vmin');

  factory ScrollPaddingBlockStart.vmax(num value) =>
      ScrollPaddingBlockStart._('${_cssNumber(value)}vmax');

  factory ScrollPaddingBlockStart.ch(num value) =>
      ScrollPaddingBlockStart._('${_cssNumber(value)}ch');

  factory ScrollPaddingBlockStart.pt(num value) =>
      ScrollPaddingBlockStart._('${_cssNumber(value)}pt');
}
