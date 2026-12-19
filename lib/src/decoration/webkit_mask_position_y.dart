part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `webkit-mask-position-y` style property.
///
/// [🇹🇷] `webkit-mask-position-y` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `webkit-mask-position-y` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(webkitMaskPositionY: WebkitMaskPositionY.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class WebkitMaskPositionY extends PageDecorationValue {
  const WebkitMaskPositionY._(super.value) : super._();
  static const top = WebkitMaskPositionY._('top');
  static const center = WebkitMaskPositionY._('center');
  static const bottom = WebkitMaskPositionY._('bottom');
  static const inherit = WebkitMaskPositionY._('inherit');
  static const initial = WebkitMaskPositionY._('initial');
  static const unset = WebkitMaskPositionY._('unset');
  static const revert = WebkitMaskPositionY._('revert');
  static const revertLayer = WebkitMaskPositionY._('revert-layer');

  factory WebkitMaskPositionY.px(num value) =>
      WebkitMaskPositionY._('${_cssNumber(value)}px');
  factory WebkitMaskPositionY.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      WebkitMaskPositionY.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory WebkitMaskPositionY.percent(num value) =>
      WebkitMaskPositionY._('${_cssNumber(value)}%');

  factory WebkitMaskPositionY.em(num value) =>
      WebkitMaskPositionY._('${_cssNumber(value)}em');

  factory WebkitMaskPositionY.rem(num value) =>
      WebkitMaskPositionY._('${_cssNumber(value)}rem');

  factory WebkitMaskPositionY.vw(num value) =>
      WebkitMaskPositionY._('${_cssNumber(value)}vw');

  factory WebkitMaskPositionY.vh(num value) =>
      WebkitMaskPositionY._('${_cssNumber(value)}vh');

  factory WebkitMaskPositionY.dvw(num value) =>
      WebkitMaskPositionY._('${_cssNumber(value)}dvw');

  factory WebkitMaskPositionY.dvh(num value) =>
      WebkitMaskPositionY._('${_cssNumber(value)}dvh');

  factory WebkitMaskPositionY.vmin(num value) =>
      WebkitMaskPositionY._('${_cssNumber(value)}vmin');

  factory WebkitMaskPositionY.vmax(num value) =>
      WebkitMaskPositionY._('${_cssNumber(value)}vmax');

  factory WebkitMaskPositionY.ch(num value) =>
      WebkitMaskPositionY._('${_cssNumber(value)}ch');

  factory WebkitMaskPositionY.pt(num value) =>
      WebkitMaskPositionY._('${_cssNumber(value)}pt');
}
