part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-block-width` style property.
///
/// [🇹🇷] `border-block-width` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-block-width` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderBlockWidth: BorderBlockWidth.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderBlockWidth extends PageDecorationValue {
  const BorderBlockWidth._(super.value) : super._();
  static const thin = BorderBlockWidth._('thin');
  static const medium = BorderBlockWidth._('medium');
  static const thick = BorderBlockWidth._('thick');
  static const inherit = BorderBlockWidth._('inherit');
  static const initial = BorderBlockWidth._('initial');
  static const unset = BorderBlockWidth._('unset');
  static const revert = BorderBlockWidth._('revert');
  static const revertLayer = BorderBlockWidth._('revert-layer');

  factory BorderBlockWidth.px(num value) =>
      BorderBlockWidth._('${_cssNumber(value)}px');
  factory BorderBlockWidth.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BorderBlockWidth.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BorderBlockWidth.em(num value) =>
      BorderBlockWidth._('${_cssNumber(value)}em');

  factory BorderBlockWidth.rem(num value) =>
      BorderBlockWidth._('${_cssNumber(value)}rem');

  factory BorderBlockWidth.vw(num value) =>
      BorderBlockWidth._('${_cssNumber(value)}vw');

  factory BorderBlockWidth.vh(num value) =>
      BorderBlockWidth._('${_cssNumber(value)}vh');

  factory BorderBlockWidth.dvw(num value) =>
      BorderBlockWidth._('${_cssNumber(value)}dvw');

  factory BorderBlockWidth.dvh(num value) =>
      BorderBlockWidth._('${_cssNumber(value)}dvh');

  factory BorderBlockWidth.vmin(num value) =>
      BorderBlockWidth._('${_cssNumber(value)}vmin');

  factory BorderBlockWidth.vmax(num value) =>
      BorderBlockWidth._('${_cssNumber(value)}vmax');

  factory BorderBlockWidth.ch(num value) =>
      BorderBlockWidth._('${_cssNumber(value)}ch');

  factory BorderBlockWidth.pt(num value) =>
      BorderBlockWidth._('${_cssNumber(value)}pt');
}
