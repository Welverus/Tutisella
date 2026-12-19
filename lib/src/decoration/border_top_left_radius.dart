part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-top-left-radius` style property.
///
/// [🇹🇷] `border-top-left-radius` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-top-left-radius` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderTopLeftRadius: BorderTopLeftRadius.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderTopLeftRadius extends PageDecorationValue {
  const BorderTopLeftRadius._(super.value) : super._();
  static const inherit = BorderTopLeftRadius._('inherit');
  static const initial = BorderTopLeftRadius._('initial');
  static const unset = BorderTopLeftRadius._('unset');
  static const revert = BorderTopLeftRadius._('revert');
  static const revertLayer = BorderTopLeftRadius._('revert-layer');

  factory BorderTopLeftRadius.px(num value) =>
      BorderTopLeftRadius._('${_cssNumber(value, min: 0)}px');
  factory BorderTopLeftRadius.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BorderTopLeftRadius.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BorderTopLeftRadius.percent(num value) =>
      BorderTopLeftRadius._('${_cssNumber(value, min: 0)}%');

  factory BorderTopLeftRadius.em(num value) =>
      BorderTopLeftRadius._('${_cssNumber(value, min: 0)}em');

  factory BorderTopLeftRadius.rem(num value) =>
      BorderTopLeftRadius._('${_cssNumber(value, min: 0)}rem');

  factory BorderTopLeftRadius.vw(num value) =>
      BorderTopLeftRadius._('${_cssNumber(value, min: 0)}vw');

  factory BorderTopLeftRadius.vh(num value) =>
      BorderTopLeftRadius._('${_cssNumber(value, min: 0)}vh');

  factory BorderTopLeftRadius.dvw(num value) =>
      BorderTopLeftRadius._('${_cssNumber(value, min: 0)}dvw');

  factory BorderTopLeftRadius.dvh(num value) =>
      BorderTopLeftRadius._('${_cssNumber(value, min: 0)}dvh');

  factory BorderTopLeftRadius.vmin(num value) =>
      BorderTopLeftRadius._('${_cssNumber(value, min: 0)}vmin');

  factory BorderTopLeftRadius.vmax(num value) =>
      BorderTopLeftRadius._('${_cssNumber(value, min: 0)}vmax');

  factory BorderTopLeftRadius.ch(num value) =>
      BorderTopLeftRadius._('${_cssNumber(value, min: 0)}ch');

  factory BorderTopLeftRadius.pt(num value) =>
      BorderTopLeftRadius._('${_cssNumber(value, min: 0)}pt');
}
