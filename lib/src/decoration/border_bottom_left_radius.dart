part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-bottom-left-radius` style property.
///
/// [🇹🇷] `border-bottom-left-radius` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-bottom-left-radius` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderBottomLeftRadius: BorderBottomLeftRadius.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderBottomLeftRadius extends PageDecorationValue {
  const BorderBottomLeftRadius._(super.value) : super._();
  static const inherit = BorderBottomLeftRadius._('inherit');
  static const initial = BorderBottomLeftRadius._('initial');
  static const unset = BorderBottomLeftRadius._('unset');
  static const revert = BorderBottomLeftRadius._('revert');
  static const revertLayer = BorderBottomLeftRadius._('revert-layer');

  factory BorderBottomLeftRadius.px(num value) =>
      BorderBottomLeftRadius._('${_cssNumber(value, min: 0)}px');
  factory BorderBottomLeftRadius.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BorderBottomLeftRadius.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BorderBottomLeftRadius.percent(num value) =>
      BorderBottomLeftRadius._('${_cssNumber(value, min: 0)}%');

  factory BorderBottomLeftRadius.em(num value) =>
      BorderBottomLeftRadius._('${_cssNumber(value, min: 0)}em');

  factory BorderBottomLeftRadius.rem(num value) =>
      BorderBottomLeftRadius._('${_cssNumber(value, min: 0)}rem');

  factory BorderBottomLeftRadius.vw(num value) =>
      BorderBottomLeftRadius._('${_cssNumber(value, min: 0)}vw');

  factory BorderBottomLeftRadius.vh(num value) =>
      BorderBottomLeftRadius._('${_cssNumber(value, min: 0)}vh');

  factory BorderBottomLeftRadius.dvw(num value) =>
      BorderBottomLeftRadius._('${_cssNumber(value, min: 0)}dvw');

  factory BorderBottomLeftRadius.dvh(num value) =>
      BorderBottomLeftRadius._('${_cssNumber(value, min: 0)}dvh');

  factory BorderBottomLeftRadius.vmin(num value) =>
      BorderBottomLeftRadius._('${_cssNumber(value, min: 0)}vmin');

  factory BorderBottomLeftRadius.vmax(num value) =>
      BorderBottomLeftRadius._('${_cssNumber(value, min: 0)}vmax');

  factory BorderBottomLeftRadius.ch(num value) =>
      BorderBottomLeftRadius._('${_cssNumber(value, min: 0)}ch');

  factory BorderBottomLeftRadius.pt(num value) =>
      BorderBottomLeftRadius._('${_cssNumber(value, min: 0)}pt');
}
