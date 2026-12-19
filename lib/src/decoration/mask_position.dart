part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `mask-position` style property.
///
/// [🇹🇷] `mask-position` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `mask-position` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(maskPosition: MaskPosition.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MaskPosition extends PageDecorationValue {
  const MaskPosition._(super.value) : super._();
  static const left = MaskPosition._('left');
  static const center = MaskPosition._('center');
  static const right = MaskPosition._('right');
  static const top = MaskPosition._('top');
  static const bottom = MaskPosition._('bottom');
  static const leftTop = MaskPosition._('left top');
  static const leftBottom = MaskPosition._('left bottom');
  static const rightTop = MaskPosition._('right top');
  static const rightBottom = MaskPosition._('right bottom');
  static const centerCenter = MaskPosition._('center center');
  static const topLeft = MaskPosition._('top left');
  static const topRight = MaskPosition._('top right');
  static const bottomLeft = MaskPosition._('bottom left');
  static const bottomRight = MaskPosition._('bottom right');
  static const inherit = MaskPosition._('inherit');
  static const initial = MaskPosition._('initial');
  static const unset = MaskPosition._('unset');
  static const revert = MaskPosition._('revert');
  static const revertLayer = MaskPosition._('revert-layer');

  factory MaskPosition.px(num value) =>
      MaskPosition._('${_cssNumber(value)}px');
  factory MaskPosition.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      MaskPosition.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory MaskPosition.percent(num value) =>
      MaskPosition._('${_cssNumber(value)}%');

  factory MaskPosition.em(num value) =>
      MaskPosition._('${_cssNumber(value)}em');

  factory MaskPosition.rem(num value) =>
      MaskPosition._('${_cssNumber(value)}rem');

  factory MaskPosition.vw(num value) =>
      MaskPosition._('${_cssNumber(value)}vw');

  factory MaskPosition.vh(num value) =>
      MaskPosition._('${_cssNumber(value)}vh');

  factory MaskPosition.dvw(num value) =>
      MaskPosition._('${_cssNumber(value)}dvw');

  factory MaskPosition.dvh(num value) =>
      MaskPosition._('${_cssNumber(value)}dvh');

  factory MaskPosition.vmin(num value) =>
      MaskPosition._('${_cssNumber(value)}vmin');

  factory MaskPosition.vmax(num value) =>
      MaskPosition._('${_cssNumber(value)}vmax');

  factory MaskPosition.ch(num value) =>
      MaskPosition._('${_cssNumber(value)}ch');

  factory MaskPosition.pt(num value) =>
      MaskPosition._('${_cssNumber(value)}pt');

  factory MaskPosition.xy(num x, num y) =>
      MaskPosition._('${_cssNumber(x)}px ${_cssNumber(y)}px');

  factory MaskPosition.percentXY(num x, num y) =>
      MaskPosition._('${_cssNumber(x)}% ${_cssNumber(y)}%');
}
