part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-end-end-radius` style property.
///
/// [🇹🇷] `border-end-end-radius` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-end-end-radius` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderEndEndRadius: BorderEndEndRadius.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderEndEndRadius extends PageDecorationValue {
  const BorderEndEndRadius._(super.value) : super._();
  static const inherit = BorderEndEndRadius._('inherit');
  static const initial = BorderEndEndRadius._('initial');
  static const unset = BorderEndEndRadius._('unset');
  static const revert = BorderEndEndRadius._('revert');
  static const revertLayer = BorderEndEndRadius._('revert-layer');

  factory BorderEndEndRadius.px(num value) =>
      BorderEndEndRadius._('${_cssNumber(value, min: 0)}px');
  factory BorderEndEndRadius.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BorderEndEndRadius.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BorderEndEndRadius.percent(num value) =>
      BorderEndEndRadius._('${_cssNumber(value, min: 0)}%');

  factory BorderEndEndRadius.em(num value) =>
      BorderEndEndRadius._('${_cssNumber(value, min: 0)}em');

  factory BorderEndEndRadius.rem(num value) =>
      BorderEndEndRadius._('${_cssNumber(value, min: 0)}rem');

  factory BorderEndEndRadius.vw(num value) =>
      BorderEndEndRadius._('${_cssNumber(value, min: 0)}vw');

  factory BorderEndEndRadius.vh(num value) =>
      BorderEndEndRadius._('${_cssNumber(value, min: 0)}vh');

  factory BorderEndEndRadius.dvw(num value) =>
      BorderEndEndRadius._('${_cssNumber(value, min: 0)}dvw');

  factory BorderEndEndRadius.dvh(num value) =>
      BorderEndEndRadius._('${_cssNumber(value, min: 0)}dvh');

  factory BorderEndEndRadius.vmin(num value) =>
      BorderEndEndRadius._('${_cssNumber(value, min: 0)}vmin');

  factory BorderEndEndRadius.vmax(num value) =>
      BorderEndEndRadius._('${_cssNumber(value, min: 0)}vmax');

  factory BorderEndEndRadius.ch(num value) =>
      BorderEndEndRadius._('${_cssNumber(value, min: 0)}ch');

  factory BorderEndEndRadius.pt(num value) =>
      BorderEndEndRadius._('${_cssNumber(value, min: 0)}pt');
}
