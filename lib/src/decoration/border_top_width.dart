part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-top-width` style property.
///
/// [🇹🇷] `border-top-width` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-top-width` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderTopWidth: BorderTopWidth.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderTopWidth extends PageDecorationValue {
  const BorderTopWidth._(super.value) : super._();
  static const thin = BorderTopWidth._('thin');
  static const medium = BorderTopWidth._('medium');
  static const thick = BorderTopWidth._('thick');
  static const inherit = BorderTopWidth._('inherit');
  static const initial = BorderTopWidth._('initial');
  static const unset = BorderTopWidth._('unset');
  static const revert = BorderTopWidth._('revert');
  static const revertLayer = BorderTopWidth._('revert-layer');

  factory BorderTopWidth.px(num value) =>
      BorderTopWidth._('${_cssNumber(value)}px');
  factory BorderTopWidth.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BorderTopWidth.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BorderTopWidth.em(num value) =>
      BorderTopWidth._('${_cssNumber(value)}em');

  factory BorderTopWidth.rem(num value) =>
      BorderTopWidth._('${_cssNumber(value)}rem');

  factory BorderTopWidth.vw(num value) =>
      BorderTopWidth._('${_cssNumber(value)}vw');

  factory BorderTopWidth.vh(num value) =>
      BorderTopWidth._('${_cssNumber(value)}vh');

  factory BorderTopWidth.dvw(num value) =>
      BorderTopWidth._('${_cssNumber(value)}dvw');

  factory BorderTopWidth.dvh(num value) =>
      BorderTopWidth._('${_cssNumber(value)}dvh');

  factory BorderTopWidth.vmin(num value) =>
      BorderTopWidth._('${_cssNumber(value)}vmin');

  factory BorderTopWidth.vmax(num value) =>
      BorderTopWidth._('${_cssNumber(value)}vmax');

  factory BorderTopWidth.ch(num value) =>
      BorderTopWidth._('${_cssNumber(value)}ch');

  factory BorderTopWidth.pt(num value) =>
      BorderTopWidth._('${_cssNumber(value)}pt');
}
