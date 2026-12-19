part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `font-smooth` style property.
///
/// [🇹🇷] `font-smooth` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `font-smooth` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(fontSmooth: FontSmooth.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FontSmooth extends PageDecorationValue {
  const FontSmooth._(super.value) : super._();
  static const auto = FontSmooth._('auto');
  static const never = FontSmooth._('never');
  static const always = FontSmooth._('always');
  static const xxSmall = FontSmooth._('xx-small');
  static const xSmall = FontSmooth._('x-small');
  static const small = FontSmooth._('small');
  static const medium = FontSmooth._('medium');
  static const large = FontSmooth._('large');
  static const xLarge = FontSmooth._('x-large');
  static const xxLarge = FontSmooth._('xx-large');
  static const xxxLarge = FontSmooth._('xxx-large');
  static const inherit = FontSmooth._('inherit');
  static const initial = FontSmooth._('initial');
  static const unset = FontSmooth._('unset');
  static const revert = FontSmooth._('revert');
  static const revertLayer = FontSmooth._('revert-layer');

  factory FontSmooth.px(num value) => FontSmooth._('${_cssNumber(value)}px');
  factory FontSmooth.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      FontSmooth.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory FontSmooth.em(num value) => FontSmooth._('${_cssNumber(value)}em');

  factory FontSmooth.rem(num value) => FontSmooth._('${_cssNumber(value)}rem');

  factory FontSmooth.vw(num value) => FontSmooth._('${_cssNumber(value)}vw');

  factory FontSmooth.vh(num value) => FontSmooth._('${_cssNumber(value)}vh');

  factory FontSmooth.dvw(num value) => FontSmooth._('${_cssNumber(value)}dvw');

  factory FontSmooth.dvh(num value) => FontSmooth._('${_cssNumber(value)}dvh');

  factory FontSmooth.vmin(num value) =>
      FontSmooth._('${_cssNumber(value)}vmin');

  factory FontSmooth.vmax(num value) =>
      FontSmooth._('${_cssNumber(value)}vmax');

  factory FontSmooth.ch(num value) => FontSmooth._('${_cssNumber(value)}ch');

  factory FontSmooth.pt(num value) => FontSmooth._('${_cssNumber(value)}pt');
}
