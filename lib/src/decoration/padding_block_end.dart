part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `padding-block-end` style property.
///
/// [🇹🇷] `padding-block-end` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `padding-block-end` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(paddingBlockEnd: PaddingBlockEnd.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class PaddingBlockEnd extends PageDecorationValue {
  const PaddingBlockEnd._(super.value) : super._();
  static const inherit = PaddingBlockEnd._('inherit');
  static const initial = PaddingBlockEnd._('initial');
  static const unset = PaddingBlockEnd._('unset');
  static const revert = PaddingBlockEnd._('revert');
  static const revertLayer = PaddingBlockEnd._('revert-layer');

  factory PaddingBlockEnd.px(num value) =>
      PaddingBlockEnd._('${_cssNumber(value, min: 0)}px');
  factory PaddingBlockEnd.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      PaddingBlockEnd.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory PaddingBlockEnd.percent(num value) =>
      PaddingBlockEnd._('${_cssNumber(value, min: 0)}%');

  factory PaddingBlockEnd.em(num value) =>
      PaddingBlockEnd._('${_cssNumber(value, min: 0)}em');

  factory PaddingBlockEnd.rem(num value) =>
      PaddingBlockEnd._('${_cssNumber(value, min: 0)}rem');

  factory PaddingBlockEnd.vw(num value) =>
      PaddingBlockEnd._('${_cssNumber(value, min: 0)}vw');

  factory PaddingBlockEnd.vh(num value) =>
      PaddingBlockEnd._('${_cssNumber(value, min: 0)}vh');

  factory PaddingBlockEnd.dvw(num value) =>
      PaddingBlockEnd._('${_cssNumber(value, min: 0)}dvw');

  factory PaddingBlockEnd.dvh(num value) =>
      PaddingBlockEnd._('${_cssNumber(value, min: 0)}dvh');

  factory PaddingBlockEnd.vmin(num value) =>
      PaddingBlockEnd._('${_cssNumber(value, min: 0)}vmin');

  factory PaddingBlockEnd.vmax(num value) =>
      PaddingBlockEnd._('${_cssNumber(value, min: 0)}vmax');

  factory PaddingBlockEnd.ch(num value) =>
      PaddingBlockEnd._('${_cssNumber(value, min: 0)}ch');

  factory PaddingBlockEnd.pt(num value) =>
      PaddingBlockEnd._('${_cssNumber(value, min: 0)}pt');
}
