part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-width` style property.
///
/// [🇹🇷] `border-width` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-width` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderWidth: BorderWidth.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderWidth extends PageDecorationValue {
  const BorderWidth._(super.value) : super._();
  static const thin = BorderWidth._('thin');
  static const medium = BorderWidth._('medium');
  static const thick = BorderWidth._('thick');
  static const inherit = BorderWidth._('inherit');
  static const initial = BorderWidth._('initial');
  static const unset = BorderWidth._('unset');
  static const revert = BorderWidth._('revert');
  static const revertLayer = BorderWidth._('revert-layer');

  factory BorderWidth.px(num value) => BorderWidth._('${_cssNumber(value)}px');
  factory BorderWidth.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BorderWidth.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BorderWidth.em(num value) => BorderWidth._('${_cssNumber(value)}em');

  factory BorderWidth.rem(num value) =>
      BorderWidth._('${_cssNumber(value)}rem');

  factory BorderWidth.vw(num value) => BorderWidth._('${_cssNumber(value)}vw');

  factory BorderWidth.vh(num value) => BorderWidth._('${_cssNumber(value)}vh');

  factory BorderWidth.dvw(num value) =>
      BorderWidth._('${_cssNumber(value)}dvw');

  factory BorderWidth.dvh(num value) =>
      BorderWidth._('${_cssNumber(value)}dvh');

  factory BorderWidth.vmin(num value) =>
      BorderWidth._('${_cssNumber(value)}vmin');

  factory BorderWidth.vmax(num value) =>
      BorderWidth._('${_cssNumber(value)}vmax');

  factory BorderWidth.ch(num value) => BorderWidth._('${_cssNumber(value)}ch');

  factory BorderWidth.pt(num value) => BorderWidth._('${_cssNumber(value)}pt');
}
