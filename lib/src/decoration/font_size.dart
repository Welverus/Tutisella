part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `font-size` style property.
///
/// [🇹🇷] `font-size` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `font-size` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(fontSize: FontSize.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class FontSize extends PageDecorationValue {
  const FontSize._(super.value) : super._();
  static const xxSmall = FontSize._('xx-small');
  static const xSmall = FontSize._('x-small');
  static const small = FontSize._('small');
  static const medium = FontSize._('medium');
  static const large = FontSize._('large');
  static const xLarge = FontSize._('x-large');
  static const xxLarge = FontSize._('xx-large');
  static const xxxLarge = FontSize._('xxx-large');
  static const larger = FontSize._('larger');
  static const smaller = FontSize._('smaller');
  static const math = FontSize._('math');
  static const inherit = FontSize._('inherit');
  static const initial = FontSize._('initial');
  static const unset = FontSize._('unset');
  static const revert = FontSize._('revert');
  static const revertLayer = FontSize._('revert-layer');

  factory FontSize.px(num value) =>
      FontSize._('${_cssNumber(value, min: 0)}px');
  factory FontSize.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      FontSize.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory FontSize.percent(num value) =>
      FontSize._('${_cssNumber(value, min: 0)}%');

  factory FontSize.em(num value) =>
      FontSize._('${_cssNumber(value, min: 0)}em');

  factory FontSize.rem(num value) =>
      FontSize._('${_cssNumber(value, min: 0)}rem');

  factory FontSize.vw(num value) =>
      FontSize._('${_cssNumber(value, min: 0)}vw');

  factory FontSize.vh(num value) =>
      FontSize._('${_cssNumber(value, min: 0)}vh');

  factory FontSize.dvw(num value) =>
      FontSize._('${_cssNumber(value, min: 0)}dvw');

  factory FontSize.dvh(num value) =>
      FontSize._('${_cssNumber(value, min: 0)}dvh');

  factory FontSize.vmin(num value) =>
      FontSize._('${_cssNumber(value, min: 0)}vmin');

  factory FontSize.vmax(num value) =>
      FontSize._('${_cssNumber(value, min: 0)}vmax');

  factory FontSize.ch(num value) =>
      FontSize._('${_cssNumber(value, min: 0)}ch');

  factory FontSize.pt(num value) =>
      FontSize._('${_cssNumber(value, min: 0)}pt');
}
