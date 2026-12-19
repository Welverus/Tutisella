part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `outline-width` style property.
///
/// [🇹🇷] `outline-width` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `outline-width` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(outlineWidth: OutlineWidth.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class OutlineWidth extends PageDecorationValue {
  const OutlineWidth._(super.value) : super._();
  static const thin = OutlineWidth._('thin');
  static const medium = OutlineWidth._('medium');
  static const thick = OutlineWidth._('thick');
  static const inherit = OutlineWidth._('inherit');
  static const initial = OutlineWidth._('initial');
  static const unset = OutlineWidth._('unset');
  static const revert = OutlineWidth._('revert');
  static const revertLayer = OutlineWidth._('revert-layer');

  factory OutlineWidth.px(num value) =>
      OutlineWidth._('${_cssNumber(value)}px');
  factory OutlineWidth.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      OutlineWidth.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory OutlineWidth.em(num value) =>
      OutlineWidth._('${_cssNumber(value)}em');

  factory OutlineWidth.rem(num value) =>
      OutlineWidth._('${_cssNumber(value)}rem');

  factory OutlineWidth.vw(num value) =>
      OutlineWidth._('${_cssNumber(value)}vw');

  factory OutlineWidth.vh(num value) =>
      OutlineWidth._('${_cssNumber(value)}vh');

  factory OutlineWidth.dvw(num value) =>
      OutlineWidth._('${_cssNumber(value)}dvw');

  factory OutlineWidth.dvh(num value) =>
      OutlineWidth._('${_cssNumber(value)}dvh');

  factory OutlineWidth.vmin(num value) =>
      OutlineWidth._('${_cssNumber(value)}vmin');

  factory OutlineWidth.vmax(num value) =>
      OutlineWidth._('${_cssNumber(value)}vmax');

  factory OutlineWidth.ch(num value) =>
      OutlineWidth._('${_cssNumber(value)}ch');

  factory OutlineWidth.pt(num value) =>
      OutlineWidth._('${_cssNumber(value)}pt');
}
