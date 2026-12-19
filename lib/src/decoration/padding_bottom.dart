part of '../decoration.dart';

final class PaddingBottom extends PageDecorationValue {
  const PaddingBottom._(super.value) : super._();
  static const inherit = PaddingBottom._('inherit');
  static const initial = PaddingBottom._('initial');
  static const unset = PaddingBottom._('unset');
  static const revert = PaddingBottom._('revert');
  static const revertLayer = PaddingBottom._('revert-layer');

  factory PaddingBottom.px(num value) =>
      PaddingBottom._('${_cssNumber(value, min: 0)}px');
  factory PaddingBottom.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      PaddingBottom.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory PaddingBottom.percent(num value) =>
      PaddingBottom._('${_cssNumber(value, min: 0)}%');

  factory PaddingBottom.em(num value) =>
      PaddingBottom._('${_cssNumber(value, min: 0)}em');

  factory PaddingBottom.rem(num value) =>
      PaddingBottom._('${_cssNumber(value, min: 0)}rem');

  factory PaddingBottom.vw(num value) =>
      PaddingBottom._('${_cssNumber(value, min: 0)}vw');

  factory PaddingBottom.vh(num value) =>
      PaddingBottom._('${_cssNumber(value, min: 0)}vh');

  factory PaddingBottom.dvw(num value) =>
      PaddingBottom._('${_cssNumber(value, min: 0)}dvw');

  factory PaddingBottom.dvh(num value) =>
      PaddingBottom._('${_cssNumber(value, min: 0)}dvh');

  factory PaddingBottom.vmin(num value) =>
      PaddingBottom._('${_cssNumber(value, min: 0)}vmin');

  factory PaddingBottom.vmax(num value) =>
      PaddingBottom._('${_cssNumber(value, min: 0)}vmax');

  factory PaddingBottom.ch(num value) =>
      PaddingBottom._('${_cssNumber(value, min: 0)}ch');

  factory PaddingBottom.pt(num value) =>
      PaddingBottom._('${_cssNumber(value, min: 0)}pt');
}
