part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-bottom-right-radius` style property.
///
/// [🇹🇷] `border-bottom-right-radius` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-bottom-right-radius` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderBottomRightRadius: BorderBottomRightRadius.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderBottomRightRadius extends PageDecorationValue {
  const BorderBottomRightRadius._(super.value) : super._();
  static const inherit = BorderBottomRightRadius._('inherit');
  static const initial = BorderBottomRightRadius._('initial');
  static const unset = BorderBottomRightRadius._('unset');
  static const revert = BorderBottomRightRadius._('revert');
  static const revertLayer = BorderBottomRightRadius._('revert-layer');

  factory BorderBottomRightRadius.px(num value) =>
      BorderBottomRightRadius._('${_cssNumber(value, min: 0)}px');
  factory BorderBottomRightRadius.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BorderBottomRightRadius.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BorderBottomRightRadius.percent(num value) =>
      BorderBottomRightRadius._('${_cssNumber(value, min: 0)}%');

  factory BorderBottomRightRadius.em(num value) =>
      BorderBottomRightRadius._('${_cssNumber(value, min: 0)}em');

  factory BorderBottomRightRadius.rem(num value) =>
      BorderBottomRightRadius._('${_cssNumber(value, min: 0)}rem');

  factory BorderBottomRightRadius.vw(num value) =>
      BorderBottomRightRadius._('${_cssNumber(value, min: 0)}vw');

  factory BorderBottomRightRadius.vh(num value) =>
      BorderBottomRightRadius._('${_cssNumber(value, min: 0)}vh');

  factory BorderBottomRightRadius.dvw(num value) =>
      BorderBottomRightRadius._('${_cssNumber(value, min: 0)}dvw');

  factory BorderBottomRightRadius.dvh(num value) =>
      BorderBottomRightRadius._('${_cssNumber(value, min: 0)}dvh');

  factory BorderBottomRightRadius.vmin(num value) =>
      BorderBottomRightRadius._('${_cssNumber(value, min: 0)}vmin');

  factory BorderBottomRightRadius.vmax(num value) =>
      BorderBottomRightRadius._('${_cssNumber(value, min: 0)}vmax');

  factory BorderBottomRightRadius.ch(num value) =>
      BorderBottomRightRadius._('${_cssNumber(value, min: 0)}ch');

  factory BorderBottomRightRadius.pt(num value) =>
      BorderBottomRightRadius._('${_cssNumber(value, min: 0)}pt');
}
