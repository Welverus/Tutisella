part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-top-right-radius` style property.
///
/// [🇹🇷] `border-top-right-radius` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-top-right-radius` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderTopRightRadius: BorderTopRightRadius.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderTopRightRadius extends PageDecorationValue {
  const BorderTopRightRadius._(super.value) : super._();
  static const inherit = BorderTopRightRadius._('inherit');
  static const initial = BorderTopRightRadius._('initial');
  static const unset = BorderTopRightRadius._('unset');
  static const revert = BorderTopRightRadius._('revert');
  static const revertLayer = BorderTopRightRadius._('revert-layer');

  factory BorderTopRightRadius.px(num value) =>
      BorderTopRightRadius._('${_cssNumber(value, min: 0)}px');
  factory BorderTopRightRadius.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BorderTopRightRadius.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BorderTopRightRadius.percent(num value) =>
      BorderTopRightRadius._('${_cssNumber(value, min: 0)}%');

  factory BorderTopRightRadius.em(num value) =>
      BorderTopRightRadius._('${_cssNumber(value, min: 0)}em');

  factory BorderTopRightRadius.rem(num value) =>
      BorderTopRightRadius._('${_cssNumber(value, min: 0)}rem');

  factory BorderTopRightRadius.vw(num value) =>
      BorderTopRightRadius._('${_cssNumber(value, min: 0)}vw');

  factory BorderTopRightRadius.vh(num value) =>
      BorderTopRightRadius._('${_cssNumber(value, min: 0)}vh');

  factory BorderTopRightRadius.dvw(num value) =>
      BorderTopRightRadius._('${_cssNumber(value, min: 0)}dvw');

  factory BorderTopRightRadius.dvh(num value) =>
      BorderTopRightRadius._('${_cssNumber(value, min: 0)}dvh');

  factory BorderTopRightRadius.vmin(num value) =>
      BorderTopRightRadius._('${_cssNumber(value, min: 0)}vmin');

  factory BorderTopRightRadius.vmax(num value) =>
      BorderTopRightRadius._('${_cssNumber(value, min: 0)}vmax');

  factory BorderTopRightRadius.ch(num value) =>
      BorderTopRightRadius._('${_cssNumber(value, min: 0)}ch');

  factory BorderTopRightRadius.pt(num value) =>
      BorderTopRightRadius._('${_cssNumber(value, min: 0)}pt');
}
