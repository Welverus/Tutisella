part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-left-width` style property.
///
/// [🇹🇷] `border-left-width` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-left-width` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderLeftWidth: BorderLeftWidth.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderLeftWidth extends PageDecorationValue {
  const BorderLeftWidth._(super.value) : super._();
  static const thin = BorderLeftWidth._('thin');
  static const medium = BorderLeftWidth._('medium');
  static const thick = BorderLeftWidth._('thick');
  static const inherit = BorderLeftWidth._('inherit');
  static const initial = BorderLeftWidth._('initial');
  static const unset = BorderLeftWidth._('unset');
  static const revert = BorderLeftWidth._('revert');
  static const revertLayer = BorderLeftWidth._('revert-layer');

  factory BorderLeftWidth.px(num value) =>
      BorderLeftWidth._('${_cssNumber(value)}px');
  factory BorderLeftWidth.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BorderLeftWidth.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BorderLeftWidth.em(num value) =>
      BorderLeftWidth._('${_cssNumber(value)}em');

  factory BorderLeftWidth.rem(num value) =>
      BorderLeftWidth._('${_cssNumber(value)}rem');

  factory BorderLeftWidth.vw(num value) =>
      BorderLeftWidth._('${_cssNumber(value)}vw');

  factory BorderLeftWidth.vh(num value) =>
      BorderLeftWidth._('${_cssNumber(value)}vh');

  factory BorderLeftWidth.dvw(num value) =>
      BorderLeftWidth._('${_cssNumber(value)}dvw');

  factory BorderLeftWidth.dvh(num value) =>
      BorderLeftWidth._('${_cssNumber(value)}dvh');

  factory BorderLeftWidth.vmin(num value) =>
      BorderLeftWidth._('${_cssNumber(value)}vmin');

  factory BorderLeftWidth.vmax(num value) =>
      BorderLeftWidth._('${_cssNumber(value)}vmax');

  factory BorderLeftWidth.ch(num value) =>
      BorderLeftWidth._('${_cssNumber(value)}ch');

  factory BorderLeftWidth.pt(num value) =>
      BorderLeftWidth._('${_cssNumber(value)}pt');
}
