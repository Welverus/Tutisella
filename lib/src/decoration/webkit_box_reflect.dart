part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `webkit-box-reflect` style property.
///
/// [🇹🇷] `webkit-box-reflect` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `webkit-box-reflect` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(webkitBoxReflect: WebkitBoxReflect.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class WebkitBoxReflect extends PageDecorationValue {
  const WebkitBoxReflect._(super.value) : super._();
  static const above = WebkitBoxReflect._('above');
  static const below = WebkitBoxReflect._('below');
  static const right = WebkitBoxReflect._('right');
  static const left = WebkitBoxReflect._('left');
  static const inherit = WebkitBoxReflect._('inherit');
  static const initial = WebkitBoxReflect._('initial');
  static const unset = WebkitBoxReflect._('unset');
  static const revert = WebkitBoxReflect._('revert');
  static const revertLayer = WebkitBoxReflect._('revert-layer');

  factory WebkitBoxReflect.px(num value) =>
      WebkitBoxReflect._('${_cssNumber(value)}px');
  factory WebkitBoxReflect.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      WebkitBoxReflect.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory WebkitBoxReflect.em(num value) =>
      WebkitBoxReflect._('${_cssNumber(value)}em');

  factory WebkitBoxReflect.rem(num value) =>
      WebkitBoxReflect._('${_cssNumber(value)}rem');

  factory WebkitBoxReflect.vw(num value) =>
      WebkitBoxReflect._('${_cssNumber(value)}vw');

  factory WebkitBoxReflect.vh(num value) =>
      WebkitBoxReflect._('${_cssNumber(value)}vh');

  factory WebkitBoxReflect.dvw(num value) =>
      WebkitBoxReflect._('${_cssNumber(value)}dvw');

  factory WebkitBoxReflect.dvh(num value) =>
      WebkitBoxReflect._('${_cssNumber(value)}dvh');

  factory WebkitBoxReflect.vmin(num value) =>
      WebkitBoxReflect._('${_cssNumber(value)}vmin');

  factory WebkitBoxReflect.vmax(num value) =>
      WebkitBoxReflect._('${_cssNumber(value)}vmax');

  factory WebkitBoxReflect.ch(num value) =>
      WebkitBoxReflect._('${_cssNumber(value)}ch');

  factory WebkitBoxReflect.pt(num value) =>
      WebkitBoxReflect._('${_cssNumber(value)}pt');

  factory WebkitBoxReflect.url(String url) => WebkitBoxReflect._(_cssUrl(url));
}
