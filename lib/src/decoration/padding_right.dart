part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `padding-right` style property.
///
/// [🇹🇷] `padding-right` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `padding-right` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(paddingRight: PaddingRight.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class PaddingRight extends PageDecorationValue {
  const PaddingRight._(super.value) : super._();
  static const inherit = PaddingRight._('inherit');
  static const initial = PaddingRight._('initial');
  static const unset = PaddingRight._('unset');
  static const revert = PaddingRight._('revert');
  static const revertLayer = PaddingRight._('revert-layer');

  factory PaddingRight.px(num value) =>
      PaddingRight._('${_cssNumber(value, min: 0)}px');
  factory PaddingRight.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      PaddingRight.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory PaddingRight.percent(num value) =>
      PaddingRight._('${_cssNumber(value, min: 0)}%');

  factory PaddingRight.em(num value) =>
      PaddingRight._('${_cssNumber(value, min: 0)}em');

  factory PaddingRight.rem(num value) =>
      PaddingRight._('${_cssNumber(value, min: 0)}rem');

  factory PaddingRight.vw(num value) =>
      PaddingRight._('${_cssNumber(value, min: 0)}vw');

  factory PaddingRight.vh(num value) =>
      PaddingRight._('${_cssNumber(value, min: 0)}vh');

  factory PaddingRight.dvw(num value) =>
      PaddingRight._('${_cssNumber(value, min: 0)}dvw');

  factory PaddingRight.dvh(num value) =>
      PaddingRight._('${_cssNumber(value, min: 0)}dvh');

  factory PaddingRight.vmin(num value) =>
      PaddingRight._('${_cssNumber(value, min: 0)}vmin');

  factory PaddingRight.vmax(num value) =>
      PaddingRight._('${_cssNumber(value, min: 0)}vmax');

  factory PaddingRight.ch(num value) =>
      PaddingRight._('${_cssNumber(value, min: 0)}ch');

  factory PaddingRight.pt(num value) =>
      PaddingRight._('${_cssNumber(value, min: 0)}pt');
}
