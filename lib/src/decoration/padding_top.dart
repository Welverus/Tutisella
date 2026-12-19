part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `padding-top` style property.
///
/// [🇹🇷] `padding-top` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `padding-top` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(paddingTop: PaddingTop.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class PaddingTop extends PageDecorationValue {
  const PaddingTop._(super.value) : super._();
  static const inherit = PaddingTop._('inherit');
  static const initial = PaddingTop._('initial');
  static const unset = PaddingTop._('unset');
  static const revert = PaddingTop._('revert');
  static const revertLayer = PaddingTop._('revert-layer');

  factory PaddingTop.px(num value) =>
      PaddingTop._('${_cssNumber(value, min: 0)}px');
  factory PaddingTop.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      PaddingTop.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory PaddingTop.percent(num value) =>
      PaddingTop._('${_cssNumber(value, min: 0)}%');

  factory PaddingTop.em(num value) =>
      PaddingTop._('${_cssNumber(value, min: 0)}em');

  factory PaddingTop.rem(num value) =>
      PaddingTop._('${_cssNumber(value, min: 0)}rem');

  factory PaddingTop.vw(num value) =>
      PaddingTop._('${_cssNumber(value, min: 0)}vw');

  factory PaddingTop.vh(num value) =>
      PaddingTop._('${_cssNumber(value, min: 0)}vh');

  factory PaddingTop.dvw(num value) =>
      PaddingTop._('${_cssNumber(value, min: 0)}dvw');

  factory PaddingTop.dvh(num value) =>
      PaddingTop._('${_cssNumber(value, min: 0)}dvh');

  factory PaddingTop.vmin(num value) =>
      PaddingTop._('${_cssNumber(value, min: 0)}vmin');

  factory PaddingTop.vmax(num value) =>
      PaddingTop._('${_cssNumber(value, min: 0)}vmax');

  factory PaddingTop.ch(num value) =>
      PaddingTop._('${_cssNumber(value, min: 0)}ch');

  factory PaddingTop.pt(num value) =>
      PaddingTop._('${_cssNumber(value, min: 0)}pt');
}
