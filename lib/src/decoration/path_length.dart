part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `path-length` style property.
///
/// [🇹🇷] `path-length` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `path-length` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(pathLength: PathLength.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class PathLength extends PageDecorationValue {
  const PathLength._(super.value) : super._();
  static const none = PathLength._('none');
  static const inherit = PathLength._('inherit');
  static const initial = PathLength._('initial');
  static const unset = PathLength._('unset');
  static const revert = PathLength._('revert');
  static const revertLayer = PathLength._('revert-layer');

  factory PathLength.px(num value) =>
      PathLength._('${_cssNumber(value, min: 0)}px');
  factory PathLength.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      PathLength.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory PathLength.em(num value) =>
      PathLength._('${_cssNumber(value, min: 0)}em');

  factory PathLength.rem(num value) =>
      PathLength._('${_cssNumber(value, min: 0)}rem');

  factory PathLength.vw(num value) =>
      PathLength._('${_cssNumber(value, min: 0)}vw');

  factory PathLength.vh(num value) =>
      PathLength._('${_cssNumber(value, min: 0)}vh');

  factory PathLength.dvw(num value) =>
      PathLength._('${_cssNumber(value, min: 0)}dvw');

  factory PathLength.dvh(num value) =>
      PathLength._('${_cssNumber(value, min: 0)}dvh');

  factory PathLength.vmin(num value) =>
      PathLength._('${_cssNumber(value, min: 0)}vmin');

  factory PathLength.vmax(num value) =>
      PathLength._('${_cssNumber(value, min: 0)}vmax');

  factory PathLength.ch(num value) =>
      PathLength._('${_cssNumber(value, min: 0)}ch');

  factory PathLength.pt(num value) =>
      PathLength._('${_cssNumber(value, min: 0)}pt');
}
