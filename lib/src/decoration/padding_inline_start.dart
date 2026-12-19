part of '../decoration.dart';

final class PaddingInlineStart extends PageDecorationValue {
  const PaddingInlineStart._(super.value) : super._();
  static const inherit = PaddingInlineStart._('inherit');
  static const initial = PaddingInlineStart._('initial');
  static const unset = PaddingInlineStart._('unset');
  static const revert = PaddingInlineStart._('revert');
  static const revertLayer = PaddingInlineStart._('revert-layer');

  factory PaddingInlineStart.px(num value) =>
      PaddingInlineStart._('${_cssNumber(value, min: 0)}px');
  factory PaddingInlineStart.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      PaddingInlineStart.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory PaddingInlineStart.percent(num value) =>
      PaddingInlineStart._('${_cssNumber(value, min: 0)}%');

  factory PaddingInlineStart.em(num value) =>
      PaddingInlineStart._('${_cssNumber(value, min: 0)}em');

  factory PaddingInlineStart.rem(num value) =>
      PaddingInlineStart._('${_cssNumber(value, min: 0)}rem');

  factory PaddingInlineStart.vw(num value) =>
      PaddingInlineStart._('${_cssNumber(value, min: 0)}vw');

  factory PaddingInlineStart.vh(num value) =>
      PaddingInlineStart._('${_cssNumber(value, min: 0)}vh');

  factory PaddingInlineStart.dvw(num value) =>
      PaddingInlineStart._('${_cssNumber(value, min: 0)}dvw');

  factory PaddingInlineStart.dvh(num value) =>
      PaddingInlineStart._('${_cssNumber(value, min: 0)}dvh');

  factory PaddingInlineStart.vmin(num value) =>
      PaddingInlineStart._('${_cssNumber(value, min: 0)}vmin');

  factory PaddingInlineStart.vmax(num value) =>
      PaddingInlineStart._('${_cssNumber(value, min: 0)}vmax');

  factory PaddingInlineStart.ch(num value) =>
      PaddingInlineStart._('${_cssNumber(value, min: 0)}ch');

  factory PaddingInlineStart.pt(num value) =>
      PaddingInlineStart._('${_cssNumber(value, min: 0)}pt');
}
