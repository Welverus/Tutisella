part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `webkit-mask-position-x` style property.
///
/// [🇹🇷] `webkit-mask-position-x` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `webkit-mask-position-x` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(webkitMaskPositionX: WebkitMaskPositionX.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class WebkitMaskPositionX extends PageDecorationValue {
  const WebkitMaskPositionX._(super.value) : super._();
  static const left = WebkitMaskPositionX._('left');
  static const center = WebkitMaskPositionX._('center');
  static const right = WebkitMaskPositionX._('right');
  static const inherit = WebkitMaskPositionX._('inherit');
  static const initial = WebkitMaskPositionX._('initial');
  static const unset = WebkitMaskPositionX._('unset');
  static const revert = WebkitMaskPositionX._('revert');
  static const revertLayer = WebkitMaskPositionX._('revert-layer');

  factory WebkitMaskPositionX.px(num value) =>
      WebkitMaskPositionX._('${_cssNumber(value)}px');
  factory WebkitMaskPositionX.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      WebkitMaskPositionX.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory WebkitMaskPositionX.percent(num value) =>
      WebkitMaskPositionX._('${_cssNumber(value)}%');

  factory WebkitMaskPositionX.em(num value) =>
      WebkitMaskPositionX._('${_cssNumber(value)}em');

  factory WebkitMaskPositionX.rem(num value) =>
      WebkitMaskPositionX._('${_cssNumber(value)}rem');

  factory WebkitMaskPositionX.vw(num value) =>
      WebkitMaskPositionX._('${_cssNumber(value)}vw');

  factory WebkitMaskPositionX.vh(num value) =>
      WebkitMaskPositionX._('${_cssNumber(value)}vh');

  factory WebkitMaskPositionX.dvw(num value) =>
      WebkitMaskPositionX._('${_cssNumber(value)}dvw');

  factory WebkitMaskPositionX.dvh(num value) =>
      WebkitMaskPositionX._('${_cssNumber(value)}dvh');

  factory WebkitMaskPositionX.vmin(num value) =>
      WebkitMaskPositionX._('${_cssNumber(value)}vmin');

  factory WebkitMaskPositionX.vmax(num value) =>
      WebkitMaskPositionX._('${_cssNumber(value)}vmax');

  factory WebkitMaskPositionX.ch(num value) =>
      WebkitMaskPositionX._('${_cssNumber(value)}ch');

  factory WebkitMaskPositionX.pt(num value) =>
      WebkitMaskPositionX._('${_cssNumber(value)}pt');
}
