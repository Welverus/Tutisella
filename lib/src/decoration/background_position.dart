part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `background-position` style property.
///
/// [🇹🇷] `background-position` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `background-position` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(backgroundPosition: BackgroundPosition.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BackgroundPosition extends PageDecorationValue {
  const BackgroundPosition._(super.value) : super._();
  static const left = BackgroundPosition._('left');
  static const center = BackgroundPosition._('center');
  static const right = BackgroundPosition._('right');
  static const top = BackgroundPosition._('top');
  static const bottom = BackgroundPosition._('bottom');
  static const leftTop = BackgroundPosition._('left top');
  static const leftBottom = BackgroundPosition._('left bottom');
  static const rightTop = BackgroundPosition._('right top');
  static const rightBottom = BackgroundPosition._('right bottom');
  static const centerCenter = BackgroundPosition._('center center');
  static const topLeft = BackgroundPosition._('top left');
  static const topRight = BackgroundPosition._('top right');
  static const bottomLeft = BackgroundPosition._('bottom left');
  static const bottomRight = BackgroundPosition._('bottom right');
  static const inherit = BackgroundPosition._('inherit');
  static const initial = BackgroundPosition._('initial');
  static const unset = BackgroundPosition._('unset');
  static const revert = BackgroundPosition._('revert');
  static const revertLayer = BackgroundPosition._('revert-layer');

  factory BackgroundPosition.px(num value) =>
      BackgroundPosition._('${_cssNumber(value)}px');
  factory BackgroundPosition.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BackgroundPosition.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BackgroundPosition.percent(num value) =>
      BackgroundPosition._('${_cssNumber(value)}%');

  factory BackgroundPosition.em(num value) =>
      BackgroundPosition._('${_cssNumber(value)}em');

  factory BackgroundPosition.rem(num value) =>
      BackgroundPosition._('${_cssNumber(value)}rem');

  factory BackgroundPosition.vw(num value) =>
      BackgroundPosition._('${_cssNumber(value)}vw');

  factory BackgroundPosition.vh(num value) =>
      BackgroundPosition._('${_cssNumber(value)}vh');

  factory BackgroundPosition.dvw(num value) =>
      BackgroundPosition._('${_cssNumber(value)}dvw');

  factory BackgroundPosition.dvh(num value) =>
      BackgroundPosition._('${_cssNumber(value)}dvh');

  factory BackgroundPosition.vmin(num value) =>
      BackgroundPosition._('${_cssNumber(value)}vmin');

  factory BackgroundPosition.vmax(num value) =>
      BackgroundPosition._('${_cssNumber(value)}vmax');

  factory BackgroundPosition.ch(num value) =>
      BackgroundPosition._('${_cssNumber(value)}ch');

  factory BackgroundPosition.pt(num value) =>
      BackgroundPosition._('${_cssNumber(value)}pt');

  factory BackgroundPosition.xy(num x, num y) =>
      BackgroundPosition._('${_cssNumber(x)}px ${_cssNumber(y)}px');

  factory BackgroundPosition.percentXY(num x, num y) =>
      BackgroundPosition._('${_cssNumber(x)}% ${_cssNumber(y)}%');
}
