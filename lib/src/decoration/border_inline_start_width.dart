part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-inline-start-width` style property.
///
/// [🇹🇷] `border-inline-start-width` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-inline-start-width` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderInlineStartWidth: BorderInlineStartWidth.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderInlineStartWidth extends PageDecorationValue {
  const BorderInlineStartWidth._(super.value) : super._();
  static const thin = BorderInlineStartWidth._('thin');
  static const medium = BorderInlineStartWidth._('medium');
  static const thick = BorderInlineStartWidth._('thick');
  static const inherit = BorderInlineStartWidth._('inherit');
  static const initial = BorderInlineStartWidth._('initial');
  static const unset = BorderInlineStartWidth._('unset');
  static const revert = BorderInlineStartWidth._('revert');
  static const revertLayer = BorderInlineStartWidth._('revert-layer');

  factory BorderInlineStartWidth.px(num value) =>
      BorderInlineStartWidth._('${_cssNumber(value)}px');
  factory BorderInlineStartWidth.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BorderInlineStartWidth.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BorderInlineStartWidth.em(num value) =>
      BorderInlineStartWidth._('${_cssNumber(value)}em');

  factory BorderInlineStartWidth.rem(num value) =>
      BorderInlineStartWidth._('${_cssNumber(value)}rem');

  factory BorderInlineStartWidth.vw(num value) =>
      BorderInlineStartWidth._('${_cssNumber(value)}vw');

  factory BorderInlineStartWidth.vh(num value) =>
      BorderInlineStartWidth._('${_cssNumber(value)}vh');

  factory BorderInlineStartWidth.dvw(num value) =>
      BorderInlineStartWidth._('${_cssNumber(value)}dvw');

  factory BorderInlineStartWidth.dvh(num value) =>
      BorderInlineStartWidth._('${_cssNumber(value)}dvh');

  factory BorderInlineStartWidth.vmin(num value) =>
      BorderInlineStartWidth._('${_cssNumber(value)}vmin');

  factory BorderInlineStartWidth.vmax(num value) =>
      BorderInlineStartWidth._('${_cssNumber(value)}vmax');

  factory BorderInlineStartWidth.ch(num value) =>
      BorderInlineStartWidth._('${_cssNumber(value)}ch');

  factory BorderInlineStartWidth.pt(num value) =>
      BorderInlineStartWidth._('${_cssNumber(value)}pt');
}
