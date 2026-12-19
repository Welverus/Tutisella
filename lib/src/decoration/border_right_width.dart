part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-right-width` style property.
///
/// [🇹🇷] `border-right-width` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-right-width` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderRightWidth: BorderRightWidth.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderRightWidth extends PageDecorationValue {
  const BorderRightWidth._(super.value) : super._();
  static const thin = BorderRightWidth._('thin');
  static const medium = BorderRightWidth._('medium');
  static const thick = BorderRightWidth._('thick');
  static const inherit = BorderRightWidth._('inherit');
  static const initial = BorderRightWidth._('initial');
  static const unset = BorderRightWidth._('unset');
  static const revert = BorderRightWidth._('revert');
  static const revertLayer = BorderRightWidth._('revert-layer');

  factory BorderRightWidth.px(num value) =>
      BorderRightWidth._('${_cssNumber(value)}px');
  factory BorderRightWidth.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BorderRightWidth.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BorderRightWidth.em(num value) =>
      BorderRightWidth._('${_cssNumber(value)}em');

  factory BorderRightWidth.rem(num value) =>
      BorderRightWidth._('${_cssNumber(value)}rem');

  factory BorderRightWidth.vw(num value) =>
      BorderRightWidth._('${_cssNumber(value)}vw');

  factory BorderRightWidth.vh(num value) =>
      BorderRightWidth._('${_cssNumber(value)}vh');

  factory BorderRightWidth.dvw(num value) =>
      BorderRightWidth._('${_cssNumber(value)}dvw');

  factory BorderRightWidth.dvh(num value) =>
      BorderRightWidth._('${_cssNumber(value)}dvh');

  factory BorderRightWidth.vmin(num value) =>
      BorderRightWidth._('${_cssNumber(value)}vmin');

  factory BorderRightWidth.vmax(num value) =>
      BorderRightWidth._('${_cssNumber(value)}vmax');

  factory BorderRightWidth.ch(num value) =>
      BorderRightWidth._('${_cssNumber(value)}ch');

  factory BorderRightWidth.pt(num value) =>
      BorderRightWidth._('${_cssNumber(value)}pt');
}
