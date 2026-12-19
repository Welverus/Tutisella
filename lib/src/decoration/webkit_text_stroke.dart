part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `webkit-text-stroke` style property.
///
/// [🇹🇷] `webkit-text-stroke` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `webkit-text-stroke` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(webkitTextStroke: WebkitTextStroke.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class WebkitTextStroke extends PageDecorationValue {
  const WebkitTextStroke._(super.value) : super._();
  static const inherit = WebkitTextStroke._('inherit');
  static const initial = WebkitTextStroke._('initial');
  static const unset = WebkitTextStroke._('unset');
  static const revert = WebkitTextStroke._('revert');
  static const revertLayer = WebkitTextStroke._('revert-layer');

  factory WebkitTextStroke.px(num value) =>
      WebkitTextStroke._('${_cssNumber(value)}px');
  factory WebkitTextStroke.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      WebkitTextStroke.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory WebkitTextStroke.em(num value) =>
      WebkitTextStroke._('${_cssNumber(value)}em');

  factory WebkitTextStroke.rem(num value) =>
      WebkitTextStroke._('${_cssNumber(value)}rem');

  factory WebkitTextStroke.vw(num value) =>
      WebkitTextStroke._('${_cssNumber(value)}vw');

  factory WebkitTextStroke.vh(num value) =>
      WebkitTextStroke._('${_cssNumber(value)}vh');

  factory WebkitTextStroke.dvw(num value) =>
      WebkitTextStroke._('${_cssNumber(value)}dvw');

  factory WebkitTextStroke.dvh(num value) =>
      WebkitTextStroke._('${_cssNumber(value)}dvh');

  factory WebkitTextStroke.vmin(num value) =>
      WebkitTextStroke._('${_cssNumber(value)}vmin');

  factory WebkitTextStroke.vmax(num value) =>
      WebkitTextStroke._('${_cssNumber(value)}vmax');

  factory WebkitTextStroke.ch(num value) =>
      WebkitTextStroke._('${_cssNumber(value)}ch');

  factory WebkitTextStroke.pt(num value) =>
      WebkitTextStroke._('${_cssNumber(value)}pt');
}
