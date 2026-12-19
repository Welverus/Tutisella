part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `offset-anchor` style property.
///
/// [🇹🇷] `offset-anchor` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `offset-anchor` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(offsetAnchor: OffsetAnchor.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class OffsetAnchor extends PageDecorationValue {
  const OffsetAnchor._(super.value) : super._();
  static const auto = OffsetAnchor._('auto');
  static const left = OffsetAnchor._('left');
  static const center = OffsetAnchor._('center');
  static const right = OffsetAnchor._('right');
  static const top = OffsetAnchor._('top');
  static const bottom = OffsetAnchor._('bottom');
  static const leftTop = OffsetAnchor._('left top');
  static const leftBottom = OffsetAnchor._('left bottom');
  static const rightTop = OffsetAnchor._('right top');
  static const rightBottom = OffsetAnchor._('right bottom');
  static const centerCenter = OffsetAnchor._('center center');
  static const topLeft = OffsetAnchor._('top left');
  static const topRight = OffsetAnchor._('top right');
  static const bottomLeft = OffsetAnchor._('bottom left');
  static const bottomRight = OffsetAnchor._('bottom right');
  static const inherit = OffsetAnchor._('inherit');
  static const initial = OffsetAnchor._('initial');
  static const unset = OffsetAnchor._('unset');
  static const revert = OffsetAnchor._('revert');
  static const revertLayer = OffsetAnchor._('revert-layer');

  factory OffsetAnchor.px(num value) =>
      OffsetAnchor._('${_cssNumber(value)}px');
  factory OffsetAnchor.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      OffsetAnchor.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory OffsetAnchor.percent(num value) =>
      OffsetAnchor._('${_cssNumber(value)}%');

  factory OffsetAnchor.em(num value) =>
      OffsetAnchor._('${_cssNumber(value)}em');

  factory OffsetAnchor.rem(num value) =>
      OffsetAnchor._('${_cssNumber(value)}rem');

  factory OffsetAnchor.vw(num value) =>
      OffsetAnchor._('${_cssNumber(value)}vw');

  factory OffsetAnchor.vh(num value) =>
      OffsetAnchor._('${_cssNumber(value)}vh');

  factory OffsetAnchor.dvw(num value) =>
      OffsetAnchor._('${_cssNumber(value)}dvw');

  factory OffsetAnchor.dvh(num value) =>
      OffsetAnchor._('${_cssNumber(value)}dvh');

  factory OffsetAnchor.vmin(num value) =>
      OffsetAnchor._('${_cssNumber(value)}vmin');

  factory OffsetAnchor.vmax(num value) =>
      OffsetAnchor._('${_cssNumber(value)}vmax');

  factory OffsetAnchor.ch(num value) =>
      OffsetAnchor._('${_cssNumber(value)}ch');

  factory OffsetAnchor.pt(num value) =>
      OffsetAnchor._('${_cssNumber(value)}pt');
}
