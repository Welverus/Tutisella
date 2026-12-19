part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-block-start-width` style property.
///
/// [🇹🇷] `border-block-start-width` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-block-start-width` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderBlockStartWidth: BorderBlockStartWidth.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderBlockStartWidth extends PageDecorationValue {
  const BorderBlockStartWidth._(super.value) : super._();
  static const thin = BorderBlockStartWidth._('thin');
  static const medium = BorderBlockStartWidth._('medium');
  static const thick = BorderBlockStartWidth._('thick');
  static const inherit = BorderBlockStartWidth._('inherit');
  static const initial = BorderBlockStartWidth._('initial');
  static const unset = BorderBlockStartWidth._('unset');
  static const revert = BorderBlockStartWidth._('revert');
  static const revertLayer = BorderBlockStartWidth._('revert-layer');

  factory BorderBlockStartWidth.px(num value) =>
      BorderBlockStartWidth._('${_cssNumber(value)}px');
  factory BorderBlockStartWidth.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BorderBlockStartWidth.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BorderBlockStartWidth.em(num value) =>
      BorderBlockStartWidth._('${_cssNumber(value)}em');

  factory BorderBlockStartWidth.rem(num value) =>
      BorderBlockStartWidth._('${_cssNumber(value)}rem');

  factory BorderBlockStartWidth.vw(num value) =>
      BorderBlockStartWidth._('${_cssNumber(value)}vw');

  factory BorderBlockStartWidth.vh(num value) =>
      BorderBlockStartWidth._('${_cssNumber(value)}vh');

  factory BorderBlockStartWidth.dvw(num value) =>
      BorderBlockStartWidth._('${_cssNumber(value)}dvw');

  factory BorderBlockStartWidth.dvh(num value) =>
      BorderBlockStartWidth._('${_cssNumber(value)}dvh');

  factory BorderBlockStartWidth.vmin(num value) =>
      BorderBlockStartWidth._('${_cssNumber(value)}vmin');

  factory BorderBlockStartWidth.vmax(num value) =>
      BorderBlockStartWidth._('${_cssNumber(value)}vmax');

  factory BorderBlockStartWidth.ch(num value) =>
      BorderBlockStartWidth._('${_cssNumber(value)}ch');

  factory BorderBlockStartWidth.pt(num value) =>
      BorderBlockStartWidth._('${_cssNumber(value)}pt');
}
