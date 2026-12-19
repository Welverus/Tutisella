part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `height` style property.
///
/// [🇹🇷] `height` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `height` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(height: Height.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Height extends PageDecorationValue {
  const Height._(super.value) : super._();
  static const auto = Height._('auto');
  static const minContent = Height._('min-content');
  static const maxContent = Height._('max-content');
  static const fitContent = Height._('fit-content');
  static const stretch = Height._('stretch');
  static const intrinsic = Height._('intrinsic');
  static const minIntrinsic = Height._('min-intrinsic');
  static const inherit = Height._('inherit');
  static const initial = Height._('initial');
  static const unset = Height._('unset');
  static const revert = Height._('revert');
  static const revertLayer = Height._('revert-layer');

  factory Height.px(num value) => Height._('${_cssNumber(value, min: 0)}px');
  factory Height.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      Height.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory Height.percent(num value) =>
      Height._('${_cssNumber(value, min: 0)}%');

  factory Height.em(num value) => Height._('${_cssNumber(value, min: 0)}em');

  factory Height.rem(num value) => Height._('${_cssNumber(value, min: 0)}rem');

  factory Height.vw(num value) => Height._('${_cssNumber(value, min: 0)}vw');

  factory Height.vh(num value) => Height._('${_cssNumber(value, min: 0)}vh');

  factory Height.dvw(num value) => Height._('${_cssNumber(value, min: 0)}dvw');

  factory Height.dvh(num value) => Height._('${_cssNumber(value, min: 0)}dvh');

  factory Height.vmin(num value) =>
      Height._('${_cssNumber(value, min: 0)}vmin');

  factory Height.vmax(num value) =>
      Height._('${_cssNumber(value, min: 0)}vmax');

  factory Height.ch(num value) => Height._('${_cssNumber(value, min: 0)}ch');

  factory Height.pt(num value) => Height._('${_cssNumber(value, min: 0)}pt');
}
