part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `webkit-border-before` style property.
///
/// [🇹🇷] `webkit-border-before` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `webkit-border-before` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(webkitBorderBefore: WebkitBorderBefore.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class WebkitBorderBefore extends PageDecorationValue {
  const WebkitBorderBefore._(super.value) : super._();
  static const thin = WebkitBorderBefore._('thin');
  static const medium = WebkitBorderBefore._('medium');
  static const thick = WebkitBorderBefore._('thick');
  static const none = WebkitBorderBefore._('none');
  static const hidden = WebkitBorderBefore._('hidden');
  static const dotted = WebkitBorderBefore._('dotted');
  static const dashed = WebkitBorderBefore._('dashed');
  static const solid = WebkitBorderBefore._('solid');
  static const double = WebkitBorderBefore._('double');
  static const groove = WebkitBorderBefore._('groove');
  static const ridge = WebkitBorderBefore._('ridge');
  static const inset = WebkitBorderBefore._('inset');
  static const outset = WebkitBorderBefore._('outset');
  static const inherit = WebkitBorderBefore._('inherit');
  static const initial = WebkitBorderBefore._('initial');
  static const unset = WebkitBorderBefore._('unset');
  static const revert = WebkitBorderBefore._('revert');
  static const revertLayer = WebkitBorderBefore._('revert-layer');

  factory WebkitBorderBefore.px(num value) =>
      WebkitBorderBefore._('${_cssNumber(value)}px');
  factory WebkitBorderBefore.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      WebkitBorderBefore.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory WebkitBorderBefore.em(num value) =>
      WebkitBorderBefore._('${_cssNumber(value)}em');

  factory WebkitBorderBefore.rem(num value) =>
      WebkitBorderBefore._('${_cssNumber(value)}rem');

  factory WebkitBorderBefore.vw(num value) =>
      WebkitBorderBefore._('${_cssNumber(value)}vw');

  factory WebkitBorderBefore.vh(num value) =>
      WebkitBorderBefore._('${_cssNumber(value)}vh');

  factory WebkitBorderBefore.dvw(num value) =>
      WebkitBorderBefore._('${_cssNumber(value)}dvw');

  factory WebkitBorderBefore.dvh(num value) =>
      WebkitBorderBefore._('${_cssNumber(value)}dvh');

  factory WebkitBorderBefore.vmin(num value) =>
      WebkitBorderBefore._('${_cssNumber(value)}vmin');

  factory WebkitBorderBefore.vmax(num value) =>
      WebkitBorderBefore._('${_cssNumber(value)}vmax');

  factory WebkitBorderBefore.ch(num value) =>
      WebkitBorderBefore._('${_cssNumber(value)}ch');

  factory WebkitBorderBefore.pt(num value) =>
      WebkitBorderBefore._('${_cssNumber(value)}pt');
}
