part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-bottom-width` style property.
///
/// [🇹🇷] `border-bottom-width` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-bottom-width` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderBottomWidth: BorderBottomWidth.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderBottomWidth extends PageDecorationValue {
  const BorderBottomWidth._(super.value) : super._();
  static const thin = BorderBottomWidth._('thin');
  static const medium = BorderBottomWidth._('medium');
  static const thick = BorderBottomWidth._('thick');
  static const inherit = BorderBottomWidth._('inherit');
  static const initial = BorderBottomWidth._('initial');
  static const unset = BorderBottomWidth._('unset');
  static const revert = BorderBottomWidth._('revert');
  static const revertLayer = BorderBottomWidth._('revert-layer');

  factory BorderBottomWidth.px(num value) =>
      BorderBottomWidth._('${_cssNumber(value)}px');
  factory BorderBottomWidth.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BorderBottomWidth.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BorderBottomWidth.em(num value) =>
      BorderBottomWidth._('${_cssNumber(value)}em');

  factory BorderBottomWidth.rem(num value) =>
      BorderBottomWidth._('${_cssNumber(value)}rem');

  factory BorderBottomWidth.vw(num value) =>
      BorderBottomWidth._('${_cssNumber(value)}vw');

  factory BorderBottomWidth.vh(num value) =>
      BorderBottomWidth._('${_cssNumber(value)}vh');

  factory BorderBottomWidth.dvw(num value) =>
      BorderBottomWidth._('${_cssNumber(value)}dvw');

  factory BorderBottomWidth.dvh(num value) =>
      BorderBottomWidth._('${_cssNumber(value)}dvh');

  factory BorderBottomWidth.vmin(num value) =>
      BorderBottomWidth._('${_cssNumber(value)}vmin');

  factory BorderBottomWidth.vmax(num value) =>
      BorderBottomWidth._('${_cssNumber(value)}vmax');

  factory BorderBottomWidth.ch(num value) =>
      BorderBottomWidth._('${_cssNumber(value)}ch');

  factory BorderBottomWidth.pt(num value) =>
      BorderBottomWidth._('${_cssNumber(value)}pt');
}
