part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-inline-end-width` style property.
///
/// [🇹🇷] `border-inline-end-width` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-inline-end-width` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderInlineEndWidth: BorderInlineEndWidth.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderInlineEndWidth extends PageDecorationValue {
  const BorderInlineEndWidth._(super.value) : super._();
  static const thin = BorderInlineEndWidth._('thin');
  static const medium = BorderInlineEndWidth._('medium');
  static const thick = BorderInlineEndWidth._('thick');
  static const inherit = BorderInlineEndWidth._('inherit');
  static const initial = BorderInlineEndWidth._('initial');
  static const unset = BorderInlineEndWidth._('unset');
  static const revert = BorderInlineEndWidth._('revert');
  static const revertLayer = BorderInlineEndWidth._('revert-layer');

  factory BorderInlineEndWidth.px(num value) =>
      BorderInlineEndWidth._('${_cssNumber(value)}px');
  factory BorderInlineEndWidth.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BorderInlineEndWidth.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BorderInlineEndWidth.em(num value) =>
      BorderInlineEndWidth._('${_cssNumber(value)}em');

  factory BorderInlineEndWidth.rem(num value) =>
      BorderInlineEndWidth._('${_cssNumber(value)}rem');

  factory BorderInlineEndWidth.vw(num value) =>
      BorderInlineEndWidth._('${_cssNumber(value)}vw');

  factory BorderInlineEndWidth.vh(num value) =>
      BorderInlineEndWidth._('${_cssNumber(value)}vh');

  factory BorderInlineEndWidth.dvw(num value) =>
      BorderInlineEndWidth._('${_cssNumber(value)}dvw');

  factory BorderInlineEndWidth.dvh(num value) =>
      BorderInlineEndWidth._('${_cssNumber(value)}dvh');

  factory BorderInlineEndWidth.vmin(num value) =>
      BorderInlineEndWidth._('${_cssNumber(value)}vmin');

  factory BorderInlineEndWidth.vmax(num value) =>
      BorderInlineEndWidth._('${_cssNumber(value)}vmax');

  factory BorderInlineEndWidth.ch(num value) =>
      BorderInlineEndWidth._('${_cssNumber(value)}ch');

  factory BorderInlineEndWidth.pt(num value) =>
      BorderInlineEndWidth._('${_cssNumber(value)}pt');
}
