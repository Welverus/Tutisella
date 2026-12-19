part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `offset-position` style property.
///
/// [🇹🇷] `offset-position` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `offset-position` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(offsetPosition: OffsetPosition.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class OffsetPosition extends PageDecorationValue {
  const OffsetPosition._(super.value) : super._();
  static const normal = OffsetPosition._('normal');
  static const auto = OffsetPosition._('auto');
  static const left = OffsetPosition._('left');
  static const center = OffsetPosition._('center');
  static const right = OffsetPosition._('right');
  static const top = OffsetPosition._('top');
  static const bottom = OffsetPosition._('bottom');
  static const leftTop = OffsetPosition._('left top');
  static const leftBottom = OffsetPosition._('left bottom');
  static const rightTop = OffsetPosition._('right top');
  static const rightBottom = OffsetPosition._('right bottom');
  static const centerCenter = OffsetPosition._('center center');
  static const topLeft = OffsetPosition._('top left');
  static const topRight = OffsetPosition._('top right');
  static const bottomLeft = OffsetPosition._('bottom left');
  static const bottomRight = OffsetPosition._('bottom right');
  static const inherit = OffsetPosition._('inherit');
  static const initial = OffsetPosition._('initial');
  static const unset = OffsetPosition._('unset');
  static const revert = OffsetPosition._('revert');
  static const revertLayer = OffsetPosition._('revert-layer');

  factory OffsetPosition.px(num value) =>
      OffsetPosition._('${_cssNumber(value)}px');
  factory OffsetPosition.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      OffsetPosition.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory OffsetPosition.percent(num value) =>
      OffsetPosition._('${_cssNumber(value)}%');

  factory OffsetPosition.em(num value) =>
      OffsetPosition._('${_cssNumber(value)}em');

  factory OffsetPosition.rem(num value) =>
      OffsetPosition._('${_cssNumber(value)}rem');

  factory OffsetPosition.vw(num value) =>
      OffsetPosition._('${_cssNumber(value)}vw');

  factory OffsetPosition.vh(num value) =>
      OffsetPosition._('${_cssNumber(value)}vh');

  factory OffsetPosition.dvw(num value) =>
      OffsetPosition._('${_cssNumber(value)}dvw');

  factory OffsetPosition.dvh(num value) =>
      OffsetPosition._('${_cssNumber(value)}dvh');

  factory OffsetPosition.vmin(num value) =>
      OffsetPosition._('${_cssNumber(value)}vmin');

  factory OffsetPosition.vmax(num value) =>
      OffsetPosition._('${_cssNumber(value)}vmax');

  factory OffsetPosition.ch(num value) =>
      OffsetPosition._('${_cssNumber(value)}ch');

  factory OffsetPosition.pt(num value) =>
      OffsetPosition._('${_cssNumber(value)}pt');
}
