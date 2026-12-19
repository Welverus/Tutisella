part of '../decoration.dart';

final class InsetInlineEnd extends PageDecorationValue {
  const InsetInlineEnd._(super.value) : super._();
  static const auto = InsetInlineEnd._('auto');
  static const inherit = InsetInlineEnd._('inherit');
  static const initial = InsetInlineEnd._('initial');
  static const unset = InsetInlineEnd._('unset');
  static const revert = InsetInlineEnd._('revert');
  static const revertLayer = InsetInlineEnd._('revert-layer');

  factory InsetInlineEnd.px(num value) =>
      InsetInlineEnd._('${_cssNumber(value)}px');
  factory InsetInlineEnd.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      InsetInlineEnd.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory InsetInlineEnd.percent(num value) =>
      InsetInlineEnd._('${_cssNumber(value)}%');

  factory InsetInlineEnd.em(num value) =>
      InsetInlineEnd._('${_cssNumber(value)}em');

  factory InsetInlineEnd.rem(num value) =>
      InsetInlineEnd._('${_cssNumber(value)}rem');

  factory InsetInlineEnd.vw(num value) =>
      InsetInlineEnd._('${_cssNumber(value)}vw');

  factory InsetInlineEnd.vh(num value) =>
      InsetInlineEnd._('${_cssNumber(value)}vh');

  factory InsetInlineEnd.dvw(num value) =>
      InsetInlineEnd._('${_cssNumber(value)}dvw');

  factory InsetInlineEnd.dvh(num value) =>
      InsetInlineEnd._('${_cssNumber(value)}dvh');

  factory InsetInlineEnd.vmin(num value) =>
      InsetInlineEnd._('${_cssNumber(value)}vmin');

  factory InsetInlineEnd.vmax(num value) =>
      InsetInlineEnd._('${_cssNumber(value)}vmax');

  factory InsetInlineEnd.ch(num value) =>
      InsetInlineEnd._('${_cssNumber(value)}ch');

  factory InsetInlineEnd.pt(num value) =>
      InsetInlineEnd._('${_cssNumber(value)}pt');
}
