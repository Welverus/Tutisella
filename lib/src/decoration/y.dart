part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `y` style property.
///
/// [🇹🇷] `y` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `y` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(y: Y.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Y extends PageDecorationValue {
  const Y._(super.value) : super._();
  static const inherit = Y._('inherit');
  static const initial = Y._('initial');
  static const unset = Y._('unset');
  static const revert = Y._('revert');
  static const revertLayer = Y._('revert-layer');

  factory Y.px(num value) => Y._('${_cssNumber(value)}px');
  factory Y.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      Y.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory Y.percent(num value) => Y._('${_cssNumber(value)}%');

  factory Y.em(num value) => Y._('${_cssNumber(value)}em');

  factory Y.rem(num value) => Y._('${_cssNumber(value)}rem');

  factory Y.vw(num value) => Y._('${_cssNumber(value)}vw');

  factory Y.vh(num value) => Y._('${_cssNumber(value)}vh');

  factory Y.dvw(num value) => Y._('${_cssNumber(value)}dvw');

  factory Y.dvh(num value) => Y._('${_cssNumber(value)}dvh');

  factory Y.vmin(num value) => Y._('${_cssNumber(value)}vmin');

  factory Y.vmax(num value) => Y._('${_cssNumber(value)}vmax');

  factory Y.ch(num value) => Y._('${_cssNumber(value)}ch');

  factory Y.pt(num value) => Y._('${_cssNumber(value)}pt');
}
