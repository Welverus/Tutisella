part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `perspective-origin` style property.
///
/// [🇹🇷] `perspective-origin` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `perspective-origin` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(perspectiveOrigin: PerspectiveOrigin.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class PerspectiveOrigin extends PageDecorationValue {
  const PerspectiveOrigin._(super.value) : super._();
  static const left = PerspectiveOrigin._('left');
  static const center = PerspectiveOrigin._('center');
  static const right = PerspectiveOrigin._('right');
  static const top = PerspectiveOrigin._('top');
  static const bottom = PerspectiveOrigin._('bottom');
  static const leftTop = PerspectiveOrigin._('left top');
  static const leftBottom = PerspectiveOrigin._('left bottom');
  static const rightTop = PerspectiveOrigin._('right top');
  static const rightBottom = PerspectiveOrigin._('right bottom');
  static const centerCenter = PerspectiveOrigin._('center center');
  static const topLeft = PerspectiveOrigin._('top left');
  static const topRight = PerspectiveOrigin._('top right');
  static const bottomLeft = PerspectiveOrigin._('bottom left');
  static const bottomRight = PerspectiveOrigin._('bottom right');
  static const inherit = PerspectiveOrigin._('inherit');
  static const initial = PerspectiveOrigin._('initial');
  static const unset = PerspectiveOrigin._('unset');
  static const revert = PerspectiveOrigin._('revert');
  static const revertLayer = PerspectiveOrigin._('revert-layer');

  factory PerspectiveOrigin.px(num value) =>
      PerspectiveOrigin._('${_cssNumber(value)}px');
  factory PerspectiveOrigin.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      PerspectiveOrigin.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory PerspectiveOrigin.percent(num value) =>
      PerspectiveOrigin._('${_cssNumber(value)}%');

  factory PerspectiveOrigin.em(num value) =>
      PerspectiveOrigin._('${_cssNumber(value)}em');

  factory PerspectiveOrigin.rem(num value) =>
      PerspectiveOrigin._('${_cssNumber(value)}rem');

  factory PerspectiveOrigin.vw(num value) =>
      PerspectiveOrigin._('${_cssNumber(value)}vw');

  factory PerspectiveOrigin.vh(num value) =>
      PerspectiveOrigin._('${_cssNumber(value)}vh');

  factory PerspectiveOrigin.dvw(num value) =>
      PerspectiveOrigin._('${_cssNumber(value)}dvw');

  factory PerspectiveOrigin.dvh(num value) =>
      PerspectiveOrigin._('${_cssNumber(value)}dvh');

  factory PerspectiveOrigin.vmin(num value) =>
      PerspectiveOrigin._('${_cssNumber(value)}vmin');

  factory PerspectiveOrigin.vmax(num value) =>
      PerspectiveOrigin._('${_cssNumber(value)}vmax');

  factory PerspectiveOrigin.ch(num value) =>
      PerspectiveOrigin._('${_cssNumber(value)}ch');

  factory PerspectiveOrigin.pt(num value) =>
      PerspectiveOrigin._('${_cssNumber(value)}pt');

  factory PerspectiveOrigin.xy(num x, num y) =>
      PerspectiveOrigin._('${_cssNumber(x)}px ${_cssNumber(y)}px');

  factory PerspectiveOrigin.percentXY(num x, num y) =>
      PerspectiveOrigin._('${_cssNumber(x)}% ${_cssNumber(y)}%');
}
