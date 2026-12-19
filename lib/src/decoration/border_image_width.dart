part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `border-image-width` style property.
///
/// [🇹🇷] `border-image-width` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `border-image-width` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(borderImageWidth: BorderImageWidth.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BorderImageWidth extends PageDecorationValue {
  const BorderImageWidth._(super.value) : super._();
  static const auto = BorderImageWidth._('auto');
  static const inherit = BorderImageWidth._('inherit');
  static const initial = BorderImageWidth._('initial');
  static const unset = BorderImageWidth._('unset');
  static const revert = BorderImageWidth._('revert');
  static const revertLayer = BorderImageWidth._('revert-layer');

  factory BorderImageWidth.number(num value) =>
      BorderImageWidth._(_cssNumber(value, min: 0));

  factory BorderImageWidth.px(num value) =>
      BorderImageWidth._('${_cssNumber(value, min: 0)}px');
  factory BorderImageWidth.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BorderImageWidth.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BorderImageWidth.percent(num value) =>
      BorderImageWidth._('${_cssNumber(value, min: 0)}%');

  factory BorderImageWidth.em(num value) =>
      BorderImageWidth._('${_cssNumber(value, min: 0)}em');

  factory BorderImageWidth.rem(num value) =>
      BorderImageWidth._('${_cssNumber(value, min: 0)}rem');

  factory BorderImageWidth.vw(num value) =>
      BorderImageWidth._('${_cssNumber(value, min: 0)}vw');

  factory BorderImageWidth.vh(num value) =>
      BorderImageWidth._('${_cssNumber(value, min: 0)}vh');

  factory BorderImageWidth.dvw(num value) =>
      BorderImageWidth._('${_cssNumber(value, min: 0)}dvw');

  factory BorderImageWidth.dvh(num value) =>
      BorderImageWidth._('${_cssNumber(value, min: 0)}dvh');

  factory BorderImageWidth.vmin(num value) =>
      BorderImageWidth._('${_cssNumber(value, min: 0)}vmin');

  factory BorderImageWidth.vmax(num value) =>
      BorderImageWidth._('${_cssNumber(value, min: 0)}vmax');

  factory BorderImageWidth.ch(num value) =>
      BorderImageWidth._('${_cssNumber(value, min: 0)}ch');

  factory BorderImageWidth.pt(num value) =>
      BorderImageWidth._('${_cssNumber(value, min: 0)}pt');
}
