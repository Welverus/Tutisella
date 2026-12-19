part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `transform-origin` style property.
///
/// [🇹🇷] `transform-origin` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `transform-origin` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(transformOrigin: TransformOrigin.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class TransformOrigin extends PageDecorationValue {
  const TransformOrigin._(super.value) : super._();
  static const left = TransformOrigin._('left');
  static const center = TransformOrigin._('center');
  static const right = TransformOrigin._('right');
  static const top = TransformOrigin._('top');
  static const bottom = TransformOrigin._('bottom');
  static const leftTop = TransformOrigin._('left top');
  static const leftBottom = TransformOrigin._('left bottom');
  static const rightTop = TransformOrigin._('right top');
  static const rightBottom = TransformOrigin._('right bottom');
  static const centerCenter = TransformOrigin._('center center');
  static const topLeft = TransformOrigin._('top left');
  static const topRight = TransformOrigin._('top right');
  static const bottomLeft = TransformOrigin._('bottom left');
  static const bottomRight = TransformOrigin._('bottom right');
  static const inherit = TransformOrigin._('inherit');
  static const initial = TransformOrigin._('initial');
  static const unset = TransformOrigin._('unset');
  static const revert = TransformOrigin._('revert');
  static const revertLayer = TransformOrigin._('revert-layer');

  factory TransformOrigin.px(num value) =>
      TransformOrigin._('${_cssNumber(value)}px');
  factory TransformOrigin.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      TransformOrigin.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory TransformOrigin.percent(num value) =>
      TransformOrigin._('${_cssNumber(value)}%');

  factory TransformOrigin.em(num value) =>
      TransformOrigin._('${_cssNumber(value)}em');

  factory TransformOrigin.rem(num value) =>
      TransformOrigin._('${_cssNumber(value)}rem');

  factory TransformOrigin.vw(num value) =>
      TransformOrigin._('${_cssNumber(value)}vw');

  factory TransformOrigin.vh(num value) =>
      TransformOrigin._('${_cssNumber(value)}vh');

  factory TransformOrigin.dvw(num value) =>
      TransformOrigin._('${_cssNumber(value)}dvw');

  factory TransformOrigin.dvh(num value) =>
      TransformOrigin._('${_cssNumber(value)}dvh');

  factory TransformOrigin.vmin(num value) =>
      TransformOrigin._('${_cssNumber(value)}vmin');

  factory TransformOrigin.vmax(num value) =>
      TransformOrigin._('${_cssNumber(value)}vmax');

  factory TransformOrigin.ch(num value) =>
      TransformOrigin._('${_cssNumber(value)}ch');

  factory TransformOrigin.pt(num value) =>
      TransformOrigin._('${_cssNumber(value)}pt');

  factory TransformOrigin.xy(num x, num y) =>
      TransformOrigin._('${_cssNumber(x)}px ${_cssNumber(y)}px');

  factory TransformOrigin.percentXY(num x, num y) =>
      TransformOrigin._('${_cssNumber(x)}% ${_cssNumber(y)}%');
}
