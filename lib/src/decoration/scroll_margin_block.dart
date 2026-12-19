part of '../decoration.dart';

final class ScrollMarginBlock extends PageDecorationValue {
  const ScrollMarginBlock._(super.value) : super._();
  static const inherit = ScrollMarginBlock._('inherit');
  static const initial = ScrollMarginBlock._('initial');
  static const unset = ScrollMarginBlock._('unset');
  static const revert = ScrollMarginBlock._('revert');
  static const revertLayer = ScrollMarginBlock._('revert-layer');

  factory ScrollMarginBlock.px(num value) =>
      ScrollMarginBlock._('${_cssNumber(value)}px');
  factory ScrollMarginBlock.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ScrollMarginBlock.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ScrollMarginBlock.em(num value) =>
      ScrollMarginBlock._('${_cssNumber(value)}em');

  factory ScrollMarginBlock.rem(num value) =>
      ScrollMarginBlock._('${_cssNumber(value)}rem');

  factory ScrollMarginBlock.vw(num value) =>
      ScrollMarginBlock._('${_cssNumber(value)}vw');

  factory ScrollMarginBlock.vh(num value) =>
      ScrollMarginBlock._('${_cssNumber(value)}vh');

  factory ScrollMarginBlock.dvw(num value) =>
      ScrollMarginBlock._('${_cssNumber(value)}dvw');

  factory ScrollMarginBlock.dvh(num value) =>
      ScrollMarginBlock._('${_cssNumber(value)}dvh');

  factory ScrollMarginBlock.vmin(num value) =>
      ScrollMarginBlock._('${_cssNumber(value)}vmin');

  factory ScrollMarginBlock.vmax(num value) =>
      ScrollMarginBlock._('${_cssNumber(value)}vmax');

  factory ScrollMarginBlock.ch(num value) =>
      ScrollMarginBlock._('${_cssNumber(value)}ch');

  factory ScrollMarginBlock.pt(num value) =>
      ScrollMarginBlock._('${_cssNumber(value)}pt');

  factory ScrollMarginBlock.pair(num start, num end) =>
      ScrollMarginBlock._('${_cssNumber(start)}px ${_cssNumber(end)}px');
}
