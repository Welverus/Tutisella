part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-inline-width` style property.
///
/// [🇹🇷] `border-inline-width` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-inline-width` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderInlineWidth: BorderInlineWidth.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderInlineWidth extends PageDecorationValue {
  const BorderInlineWidth._(super.value) : super._();
  static const thin = BorderInlineWidth._('thin');
  static const medium = BorderInlineWidth._('medium');
  static const thick = BorderInlineWidth._('thick');
  static const inherit = BorderInlineWidth._('inherit');
  static const initial = BorderInlineWidth._('initial');
  static const unset = BorderInlineWidth._('unset');
  static const revert = BorderInlineWidth._('revert');
  static const revertLayer = BorderInlineWidth._('revert-layer');

  factory BorderInlineWidth.px(num value) =>
      BorderInlineWidth._('${_cssNumber(value)}px');
  factory BorderInlineWidth.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BorderInlineWidth.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BorderInlineWidth.em(num value) =>
      BorderInlineWidth._('${_cssNumber(value)}em');

  factory BorderInlineWidth.rem(num value) =>
      BorderInlineWidth._('${_cssNumber(value)}rem');

  factory BorderInlineWidth.vw(num value) =>
      BorderInlineWidth._('${_cssNumber(value)}vw');

  factory BorderInlineWidth.vh(num value) =>
      BorderInlineWidth._('${_cssNumber(value)}vh');

  factory BorderInlineWidth.dvw(num value) =>
      BorderInlineWidth._('${_cssNumber(value)}dvw');

  factory BorderInlineWidth.dvh(num value) =>
      BorderInlineWidth._('${_cssNumber(value)}dvh');

  factory BorderInlineWidth.vmin(num value) =>
      BorderInlineWidth._('${_cssNumber(value)}vmin');

  factory BorderInlineWidth.vmax(num value) =>
      BorderInlineWidth._('${_cssNumber(value)}vmax');

  factory BorderInlineWidth.ch(num value) =>
      BorderInlineWidth._('${_cssNumber(value)}ch');

  factory BorderInlineWidth.pt(num value) =>
      BorderInlineWidth._('${_cssNumber(value)}pt');
}
