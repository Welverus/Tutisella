part of '../decoration.dart';

final class MaskBorderOutset extends PageDecorationValue {
  const MaskBorderOutset._(super.value) : super._();
  static const inherit = MaskBorderOutset._('inherit');
  static const initial = MaskBorderOutset._('initial');
  static const unset = MaskBorderOutset._('unset');
  static const revert = MaskBorderOutset._('revert');
  static const revertLayer = MaskBorderOutset._('revert-layer');

  factory MaskBorderOutset.number(num value) =>
      MaskBorderOutset._(_cssNumber(value));

  factory MaskBorderOutset.px(num value) =>
      MaskBorderOutset._('${_cssNumber(value)}px');
  factory MaskBorderOutset.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      MaskBorderOutset.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory MaskBorderOutset.em(num value) =>
      MaskBorderOutset._('${_cssNumber(value)}em');

  factory MaskBorderOutset.rem(num value) =>
      MaskBorderOutset._('${_cssNumber(value)}rem');

  factory MaskBorderOutset.vw(num value) =>
      MaskBorderOutset._('${_cssNumber(value)}vw');

  factory MaskBorderOutset.vh(num value) =>
      MaskBorderOutset._('${_cssNumber(value)}vh');

  factory MaskBorderOutset.dvw(num value) =>
      MaskBorderOutset._('${_cssNumber(value)}dvw');

  factory MaskBorderOutset.dvh(num value) =>
      MaskBorderOutset._('${_cssNumber(value)}dvh');

  factory MaskBorderOutset.vmin(num value) =>
      MaskBorderOutset._('${_cssNumber(value)}vmin');

  factory MaskBorderOutset.vmax(num value) =>
      MaskBorderOutset._('${_cssNumber(value)}vmax');

  factory MaskBorderOutset.ch(num value) =>
      MaskBorderOutset._('${_cssNumber(value)}ch');

  factory MaskBorderOutset.pt(num value) =>
      MaskBorderOutset._('${_cssNumber(value)}pt');
}
