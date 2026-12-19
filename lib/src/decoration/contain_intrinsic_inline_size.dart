part of '../decoration.dart';

final class ContainIntrinsicInlineSize extends PageDecorationValue {
  const ContainIntrinsicInlineSize._(super.value) : super._();
  static const none = ContainIntrinsicInlineSize._('none');
  static const inherit = ContainIntrinsicInlineSize._('inherit');
  static const initial = ContainIntrinsicInlineSize._('initial');
  static const unset = ContainIntrinsicInlineSize._('unset');
  static const revert = ContainIntrinsicInlineSize._('revert');
  static const revertLayer = ContainIntrinsicInlineSize._('revert-layer');

  factory ContainIntrinsicInlineSize.px(num value) =>
      ContainIntrinsicInlineSize._('${_cssNumber(value)}px');
  factory ContainIntrinsicInlineSize.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ContainIntrinsicInlineSize.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ContainIntrinsicInlineSize.em(num value) =>
      ContainIntrinsicInlineSize._('${_cssNumber(value)}em');

  factory ContainIntrinsicInlineSize.rem(num value) =>
      ContainIntrinsicInlineSize._('${_cssNumber(value)}rem');

  factory ContainIntrinsicInlineSize.vw(num value) =>
      ContainIntrinsicInlineSize._('${_cssNumber(value)}vw');

  factory ContainIntrinsicInlineSize.vh(num value) =>
      ContainIntrinsicInlineSize._('${_cssNumber(value)}vh');

  factory ContainIntrinsicInlineSize.dvw(num value) =>
      ContainIntrinsicInlineSize._('${_cssNumber(value)}dvw');

  factory ContainIntrinsicInlineSize.dvh(num value) =>
      ContainIntrinsicInlineSize._('${_cssNumber(value)}dvh');

  factory ContainIntrinsicInlineSize.vmin(num value) =>
      ContainIntrinsicInlineSize._('${_cssNumber(value)}vmin');

  factory ContainIntrinsicInlineSize.vmax(num value) =>
      ContainIntrinsicInlineSize._('${_cssNumber(value)}vmax');

  factory ContainIntrinsicInlineSize.ch(num value) =>
      ContainIntrinsicInlineSize._('${_cssNumber(value)}ch');

  factory ContainIntrinsicInlineSize.pt(num value) =>
      ContainIntrinsicInlineSize._('${_cssNumber(value)}pt');
}
