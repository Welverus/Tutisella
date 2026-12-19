part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `padding-inline-end` style property.
///
/// [🇹🇷] `padding-inline-end` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `padding-inline-end` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(paddingInlineEnd: PaddingInlineEnd.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class PaddingInlineEnd extends PageDecorationValue {
  const PaddingInlineEnd._(super.value) : super._();
  static const inherit = PaddingInlineEnd._('inherit');
  static const initial = PaddingInlineEnd._('initial');
  static const unset = PaddingInlineEnd._('unset');
  static const revert = PaddingInlineEnd._('revert');
  static const revertLayer = PaddingInlineEnd._('revert-layer');

  factory PaddingInlineEnd.px(num value) =>
      PaddingInlineEnd._('${_cssNumber(value, min: 0)}px');
  factory PaddingInlineEnd.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      PaddingInlineEnd.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory PaddingInlineEnd.percent(num value) =>
      PaddingInlineEnd._('${_cssNumber(value, min: 0)}%');

  factory PaddingInlineEnd.em(num value) =>
      PaddingInlineEnd._('${_cssNumber(value, min: 0)}em');

  factory PaddingInlineEnd.rem(num value) =>
      PaddingInlineEnd._('${_cssNumber(value, min: 0)}rem');

  factory PaddingInlineEnd.vw(num value) =>
      PaddingInlineEnd._('${_cssNumber(value, min: 0)}vw');

  factory PaddingInlineEnd.vh(num value) =>
      PaddingInlineEnd._('${_cssNumber(value, min: 0)}vh');

  factory PaddingInlineEnd.dvw(num value) =>
      PaddingInlineEnd._('${_cssNumber(value, min: 0)}dvw');

  factory PaddingInlineEnd.dvh(num value) =>
      PaddingInlineEnd._('${_cssNumber(value, min: 0)}dvh');

  factory PaddingInlineEnd.vmin(num value) =>
      PaddingInlineEnd._('${_cssNumber(value, min: 0)}vmin');

  factory PaddingInlineEnd.vmax(num value) =>
      PaddingInlineEnd._('${_cssNumber(value, min: 0)}vmax');

  factory PaddingInlineEnd.ch(num value) =>
      PaddingInlineEnd._('${_cssNumber(value, min: 0)}ch');

  factory PaddingInlineEnd.pt(num value) =>
      PaddingInlineEnd._('${_cssNumber(value, min: 0)}pt');
}
