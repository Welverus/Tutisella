part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `padding-block-start` style property.
///
/// [🇹🇷] `padding-block-start` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `padding-block-start` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(paddingBlockStart: PaddingBlockStart.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class PaddingBlockStart extends PageDecorationValue {
  const PaddingBlockStart._(super.value) : super._();
  static const inherit = PaddingBlockStart._('inherit');
  static const initial = PaddingBlockStart._('initial');
  static const unset = PaddingBlockStart._('unset');
  static const revert = PaddingBlockStart._('revert');
  static const revertLayer = PaddingBlockStart._('revert-layer');

  factory PaddingBlockStart.px(num value) =>
      PaddingBlockStart._('${_cssNumber(value, min: 0)}px');
  factory PaddingBlockStart.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      PaddingBlockStart.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory PaddingBlockStart.percent(num value) =>
      PaddingBlockStart._('${_cssNumber(value, min: 0)}%');

  factory PaddingBlockStart.em(num value) =>
      PaddingBlockStart._('${_cssNumber(value, min: 0)}em');

  factory PaddingBlockStart.rem(num value) =>
      PaddingBlockStart._('${_cssNumber(value, min: 0)}rem');

  factory PaddingBlockStart.vw(num value) =>
      PaddingBlockStart._('${_cssNumber(value, min: 0)}vw');

  factory PaddingBlockStart.vh(num value) =>
      PaddingBlockStart._('${_cssNumber(value, min: 0)}vh');

  factory PaddingBlockStart.dvw(num value) =>
      PaddingBlockStart._('${_cssNumber(value, min: 0)}dvw');

  factory PaddingBlockStart.dvh(num value) =>
      PaddingBlockStart._('${_cssNumber(value, min: 0)}dvh');

  factory PaddingBlockStart.vmin(num value) =>
      PaddingBlockStart._('${_cssNumber(value, min: 0)}vmin');

  factory PaddingBlockStart.vmax(num value) =>
      PaddingBlockStart._('${_cssNumber(value, min: 0)}vmax');

  factory PaddingBlockStart.ch(num value) =>
      PaddingBlockStart._('${_cssNumber(value, min: 0)}ch');

  factory PaddingBlockStart.pt(num value) =>
      PaddingBlockStart._('${_cssNumber(value, min: 0)}pt');
}
