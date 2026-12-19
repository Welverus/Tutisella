part of '../decoration.dart';

final class BorderImageOutset extends PageDecorationValue {
  const BorderImageOutset._(super.value) : super._();
  static const inherit = BorderImageOutset._('inherit');
  static const initial = BorderImageOutset._('initial');
  static const unset = BorderImageOutset._('unset');
  static const revert = BorderImageOutset._('revert');
  static const revertLayer = BorderImageOutset._('revert-layer');

  factory BorderImageOutset.number(num value) =>
      BorderImageOutset._(_cssNumber(value, min: 0));

  factory BorderImageOutset.px(num value) =>
      BorderImageOutset._('${_cssNumber(value, min: 0)}px');
  factory BorderImageOutset.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BorderImageOutset.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BorderImageOutset.em(num value) =>
      BorderImageOutset._('${_cssNumber(value, min: 0)}em');

  factory BorderImageOutset.rem(num value) =>
      BorderImageOutset._('${_cssNumber(value, min: 0)}rem');

  factory BorderImageOutset.vw(num value) =>
      BorderImageOutset._('${_cssNumber(value, min: 0)}vw');

  factory BorderImageOutset.vh(num value) =>
      BorderImageOutset._('${_cssNumber(value, min: 0)}vh');

  factory BorderImageOutset.dvw(num value) =>
      BorderImageOutset._('${_cssNumber(value, min: 0)}dvw');

  factory BorderImageOutset.dvh(num value) =>
      BorderImageOutset._('${_cssNumber(value, min: 0)}dvh');

  factory BorderImageOutset.vmin(num value) =>
      BorderImageOutset._('${_cssNumber(value, min: 0)}vmin');

  factory BorderImageOutset.vmax(num value) =>
      BorderImageOutset._('${_cssNumber(value, min: 0)}vmax');

  factory BorderImageOutset.ch(num value) =>
      BorderImageOutset._('${_cssNumber(value, min: 0)}ch');

  factory BorderImageOutset.pt(num value) =>
      BorderImageOutset._('${_cssNumber(value, min: 0)}pt');
}
