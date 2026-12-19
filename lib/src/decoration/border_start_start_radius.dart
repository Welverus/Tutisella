part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-start-start-radius` style property.
///
/// [🇹🇷] `border-start-start-radius` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-start-start-radius` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderStartStartRadius: BorderStartStartRadius.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderStartStartRadius extends PageDecorationValue {
  const BorderStartStartRadius._(super.value) : super._();
  static const inherit = BorderStartStartRadius._('inherit');
  static const initial = BorderStartStartRadius._('initial');
  static const unset = BorderStartStartRadius._('unset');
  static const revert = BorderStartStartRadius._('revert');
  static const revertLayer = BorderStartStartRadius._('revert-layer');

  factory BorderStartStartRadius.px(num value) =>
      BorderStartStartRadius._('${_cssNumber(value, min: 0)}px');
  factory BorderStartStartRadius.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BorderStartStartRadius.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BorderStartStartRadius.percent(num value) =>
      BorderStartStartRadius._('${_cssNumber(value, min: 0)}%');

  factory BorderStartStartRadius.em(num value) =>
      BorderStartStartRadius._('${_cssNumber(value, min: 0)}em');

  factory BorderStartStartRadius.rem(num value) =>
      BorderStartStartRadius._('${_cssNumber(value, min: 0)}rem');

  factory BorderStartStartRadius.vw(num value) =>
      BorderStartStartRadius._('${_cssNumber(value, min: 0)}vw');

  factory BorderStartStartRadius.vh(num value) =>
      BorderStartStartRadius._('${_cssNumber(value, min: 0)}vh');

  factory BorderStartStartRadius.dvw(num value) =>
      BorderStartStartRadius._('${_cssNumber(value, min: 0)}dvw');

  factory BorderStartStartRadius.dvh(num value) =>
      BorderStartStartRadius._('${_cssNumber(value, min: 0)}dvh');

  factory BorderStartStartRadius.vmin(num value) =>
      BorderStartStartRadius._('${_cssNumber(value, min: 0)}vmin');

  factory BorderStartStartRadius.vmax(num value) =>
      BorderStartStartRadius._('${_cssNumber(value, min: 0)}vmax');

  factory BorderStartStartRadius.ch(num value) =>
      BorderStartStartRadius._('${_cssNumber(value, min: 0)}ch');

  factory BorderStartStartRadius.pt(num value) =>
      BorderStartStartRadius._('${_cssNumber(value, min: 0)}pt');
}
