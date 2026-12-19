part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `object-position` style property.
///
/// [🇹🇷] `object-position` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `object-position` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(objectPosition: ObjectPosition.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ObjectPosition extends PageDecorationValue {
  const ObjectPosition._(super.value) : super._();
  static const left = ObjectPosition._('left');
  static const center = ObjectPosition._('center');
  static const right = ObjectPosition._('right');
  static const top = ObjectPosition._('top');
  static const bottom = ObjectPosition._('bottom');
  static const leftTop = ObjectPosition._('left top');
  static const leftBottom = ObjectPosition._('left bottom');
  static const rightTop = ObjectPosition._('right top');
  static const rightBottom = ObjectPosition._('right bottom');
  static const centerCenter = ObjectPosition._('center center');
  static const topLeft = ObjectPosition._('top left');
  static const topRight = ObjectPosition._('top right');
  static const bottomLeft = ObjectPosition._('bottom left');
  static const bottomRight = ObjectPosition._('bottom right');
  static const inherit = ObjectPosition._('inherit');
  static const initial = ObjectPosition._('initial');
  static const unset = ObjectPosition._('unset');
  static const revert = ObjectPosition._('revert');
  static const revertLayer = ObjectPosition._('revert-layer');

  factory ObjectPosition.px(num value) =>
      ObjectPosition._('${_cssNumber(value)}px');
  factory ObjectPosition.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ObjectPosition.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ObjectPosition.percent(num value) =>
      ObjectPosition._('${_cssNumber(value)}%');

  factory ObjectPosition.em(num value) =>
      ObjectPosition._('${_cssNumber(value)}em');

  factory ObjectPosition.rem(num value) =>
      ObjectPosition._('${_cssNumber(value)}rem');

  factory ObjectPosition.vw(num value) =>
      ObjectPosition._('${_cssNumber(value)}vw');

  factory ObjectPosition.vh(num value) =>
      ObjectPosition._('${_cssNumber(value)}vh');

  factory ObjectPosition.dvw(num value) =>
      ObjectPosition._('${_cssNumber(value)}dvw');

  factory ObjectPosition.dvh(num value) =>
      ObjectPosition._('${_cssNumber(value)}dvh');

  factory ObjectPosition.vmin(num value) =>
      ObjectPosition._('${_cssNumber(value)}vmin');

  factory ObjectPosition.vmax(num value) =>
      ObjectPosition._('${_cssNumber(value)}vmax');

  factory ObjectPosition.ch(num value) =>
      ObjectPosition._('${_cssNumber(value)}ch');

  factory ObjectPosition.pt(num value) =>
      ObjectPosition._('${_cssNumber(value)}pt');

  factory ObjectPosition.xy(num x, num y) =>
      ObjectPosition._('${_cssNumber(x)}px ${_cssNumber(y)}px');

  factory ObjectPosition.percentXY(num x, num y) =>
      ObjectPosition._('${_cssNumber(x)}% ${_cssNumber(y)}%');
}
