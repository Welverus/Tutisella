part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-block-end-width` style property.
///
/// [🇹🇷] `border-block-end-width` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-block-end-width` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderBlockEndWidth: BorderBlockEndWidth.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderBlockEndWidth extends PageDecorationValue {
  const BorderBlockEndWidth._(super.value) : super._();
  static const thin = BorderBlockEndWidth._('thin');
  static const medium = BorderBlockEndWidth._('medium');
  static const thick = BorderBlockEndWidth._('thick');
  static const inherit = BorderBlockEndWidth._('inherit');
  static const initial = BorderBlockEndWidth._('initial');
  static const unset = BorderBlockEndWidth._('unset');
  static const revert = BorderBlockEndWidth._('revert');
  static const revertLayer = BorderBlockEndWidth._('revert-layer');

  factory BorderBlockEndWidth.px(num value) =>
      BorderBlockEndWidth._('${_cssNumber(value)}px');
  factory BorderBlockEndWidth.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BorderBlockEndWidth.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BorderBlockEndWidth.em(num value) =>
      BorderBlockEndWidth._('${_cssNumber(value)}em');

  factory BorderBlockEndWidth.rem(num value) =>
      BorderBlockEndWidth._('${_cssNumber(value)}rem');

  factory BorderBlockEndWidth.vw(num value) =>
      BorderBlockEndWidth._('${_cssNumber(value)}vw');

  factory BorderBlockEndWidth.vh(num value) =>
      BorderBlockEndWidth._('${_cssNumber(value)}vh');

  factory BorderBlockEndWidth.dvw(num value) =>
      BorderBlockEndWidth._('${_cssNumber(value)}dvw');

  factory BorderBlockEndWidth.dvh(num value) =>
      BorderBlockEndWidth._('${_cssNumber(value)}dvh');

  factory BorderBlockEndWidth.vmin(num value) =>
      BorderBlockEndWidth._('${_cssNumber(value)}vmin');

  factory BorderBlockEndWidth.vmax(num value) =>
      BorderBlockEndWidth._('${_cssNumber(value)}vmax');

  factory BorderBlockEndWidth.ch(num value) =>
      BorderBlockEndWidth._('${_cssNumber(value)}ch');

  factory BorderBlockEndWidth.pt(num value) =>
      BorderBlockEndWidth._('${_cssNumber(value)}pt');
}
