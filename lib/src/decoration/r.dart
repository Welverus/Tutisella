part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `r` style property.
///
/// [🇹🇷] `r` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `r` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(r: R.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class R extends PageDecorationValue {
  const R._(super.value) : super._();
  static const inherit = R._('inherit');
  static const initial = R._('initial');
  static const unset = R._('unset');
  static const revert = R._('revert');
  static const revertLayer = R._('revert-layer');

  factory R.px(num value) => R._('${_cssNumber(value)}px');
  factory R.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      R.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory R.percent(num value) => R._('${_cssNumber(value)}%');

  factory R.em(num value) => R._('${_cssNumber(value)}em');

  factory R.rem(num value) => R._('${_cssNumber(value)}rem');

  factory R.vw(num value) => R._('${_cssNumber(value)}vw');

  factory R.vh(num value) => R._('${_cssNumber(value)}vh');

  factory R.dvw(num value) => R._('${_cssNumber(value)}dvw');

  factory R.dvh(num value) => R._('${_cssNumber(value)}dvh');

  factory R.vmin(num value) => R._('${_cssNumber(value)}vmin');

  factory R.vmax(num value) => R._('${_cssNumber(value)}vmax');

  factory R.ch(num value) => R._('${_cssNumber(value)}ch');

  factory R.pt(num value) => R._('${_cssNumber(value)}pt');
}
