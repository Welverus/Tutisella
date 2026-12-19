part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-end-start-radius` style property.
///
/// [🇹🇷] `border-end-start-radius` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-end-start-radius` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderEndStartRadius: BorderEndStartRadius.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderEndStartRadius extends PageDecorationValue {
  const BorderEndStartRadius._(super.value) : super._();
  static const inherit = BorderEndStartRadius._('inherit');
  static const initial = BorderEndStartRadius._('initial');
  static const unset = BorderEndStartRadius._('unset');
  static const revert = BorderEndStartRadius._('revert');
  static const revertLayer = BorderEndStartRadius._('revert-layer');

  factory BorderEndStartRadius.px(num value) =>
      BorderEndStartRadius._('${_cssNumber(value, min: 0)}px');
  factory BorderEndStartRadius.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BorderEndStartRadius.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BorderEndStartRadius.percent(num value) =>
      BorderEndStartRadius._('${_cssNumber(value, min: 0)}%');

  factory BorderEndStartRadius.em(num value) =>
      BorderEndStartRadius._('${_cssNumber(value, min: 0)}em');

  factory BorderEndStartRadius.rem(num value) =>
      BorderEndStartRadius._('${_cssNumber(value, min: 0)}rem');

  factory BorderEndStartRadius.vw(num value) =>
      BorderEndStartRadius._('${_cssNumber(value, min: 0)}vw');

  factory BorderEndStartRadius.vh(num value) =>
      BorderEndStartRadius._('${_cssNumber(value, min: 0)}vh');

  factory BorderEndStartRadius.dvw(num value) =>
      BorderEndStartRadius._('${_cssNumber(value, min: 0)}dvw');

  factory BorderEndStartRadius.dvh(num value) =>
      BorderEndStartRadius._('${_cssNumber(value, min: 0)}dvh');

  factory BorderEndStartRadius.vmin(num value) =>
      BorderEndStartRadius._('${_cssNumber(value, min: 0)}vmin');

  factory BorderEndStartRadius.vmax(num value) =>
      BorderEndStartRadius._('${_cssNumber(value, min: 0)}vmax');

  factory BorderEndStartRadius.ch(num value) =>
      BorderEndStartRadius._('${_cssNumber(value, min: 0)}ch');

  factory BorderEndStartRadius.pt(num value) =>
      BorderEndStartRadius._('${_cssNumber(value, min: 0)}pt');
}
