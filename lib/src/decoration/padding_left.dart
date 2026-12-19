part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `padding-left` style property.
///
/// [🇹🇷] `padding-left` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `padding-left` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(paddingLeft: PaddingLeft.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class PaddingLeft extends PageDecorationValue {
  const PaddingLeft._(super.value) : super._();
  static const inherit = PaddingLeft._('inherit');
  static const initial = PaddingLeft._('initial');
  static const unset = PaddingLeft._('unset');
  static const revert = PaddingLeft._('revert');
  static const revertLayer = PaddingLeft._('revert-layer');

  factory PaddingLeft.px(num value) =>
      PaddingLeft._('${_cssNumber(value, min: 0)}px');
  factory PaddingLeft.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      PaddingLeft.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory PaddingLeft.percent(num value) =>
      PaddingLeft._('${_cssNumber(value, min: 0)}%');

  factory PaddingLeft.em(num value) =>
      PaddingLeft._('${_cssNumber(value, min: 0)}em');

  factory PaddingLeft.rem(num value) =>
      PaddingLeft._('${_cssNumber(value, min: 0)}rem');

  factory PaddingLeft.vw(num value) =>
      PaddingLeft._('${_cssNumber(value, min: 0)}vw');

  factory PaddingLeft.vh(num value) =>
      PaddingLeft._('${_cssNumber(value, min: 0)}vh');

  factory PaddingLeft.dvw(num value) =>
      PaddingLeft._('${_cssNumber(value, min: 0)}dvw');

  factory PaddingLeft.dvh(num value) =>
      PaddingLeft._('${_cssNumber(value, min: 0)}dvh');

  factory PaddingLeft.vmin(num value) =>
      PaddingLeft._('${_cssNumber(value, min: 0)}vmin');

  factory PaddingLeft.vmax(num value) =>
      PaddingLeft._('${_cssNumber(value, min: 0)}vmax');

  factory PaddingLeft.ch(num value) =>
      PaddingLeft._('${_cssNumber(value, min: 0)}ch');

  factory PaddingLeft.pt(num value) =>
      PaddingLeft._('${_cssNumber(value, min: 0)}pt');
}
