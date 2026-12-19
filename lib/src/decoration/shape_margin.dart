part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `shape-margin` style property.
///
/// [🇹🇷] `shape-margin` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `shape-margin` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(shapeMargin: ShapeMargin.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ShapeMargin extends PageDecorationValue {
  const ShapeMargin._(super.value) : super._();
  static const inherit = ShapeMargin._('inherit');
  static const initial = ShapeMargin._('initial');
  static const unset = ShapeMargin._('unset');
  static const revert = ShapeMargin._('revert');
  static const revertLayer = ShapeMargin._('revert-layer');

  factory ShapeMargin.px(num value) => ShapeMargin._('${_cssNumber(value)}px');
  factory ShapeMargin.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ShapeMargin.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ShapeMargin.percent(num value) =>
      ShapeMargin._('${_cssNumber(value)}%');

  factory ShapeMargin.em(num value) => ShapeMargin._('${_cssNumber(value)}em');

  factory ShapeMargin.rem(num value) =>
      ShapeMargin._('${_cssNumber(value)}rem');

  factory ShapeMargin.vw(num value) => ShapeMargin._('${_cssNumber(value)}vw');

  factory ShapeMargin.vh(num value) => ShapeMargin._('${_cssNumber(value)}vh');

  factory ShapeMargin.dvw(num value) =>
      ShapeMargin._('${_cssNumber(value)}dvw');

  factory ShapeMargin.dvh(num value) =>
      ShapeMargin._('${_cssNumber(value)}dvh');

  factory ShapeMargin.vmin(num value) =>
      ShapeMargin._('${_cssNumber(value)}vmin');

  factory ShapeMargin.vmax(num value) =>
      ShapeMargin._('${_cssNumber(value)}vmax');

  factory ShapeMargin.ch(num value) => ShapeMargin._('${_cssNumber(value)}ch');

  factory ShapeMargin.pt(num value) => ShapeMargin._('${_cssNumber(value)}pt');
}
