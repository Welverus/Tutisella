part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `padding-inline` style property.
///
/// [🇹🇷] `padding-inline` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `padding-inline` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(paddingInline: PaddingInline.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class PaddingInline extends PageDecorationValue {
  const PaddingInline._(super.value) : super._();
  static const inherit = PaddingInline._('inherit');
  static const initial = PaddingInline._('initial');
  static const unset = PaddingInline._('unset');
  static const revert = PaddingInline._('revert');
  static const revertLayer = PaddingInline._('revert-layer');

  factory PaddingInline.px(num value) =>
      PaddingInline._('${_cssNumber(value, min: 0)}px');
  factory PaddingInline.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      PaddingInline.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory PaddingInline.percent(num value) =>
      PaddingInline._('${_cssNumber(value, min: 0)}%');

  factory PaddingInline.em(num value) =>
      PaddingInline._('${_cssNumber(value, min: 0)}em');

  factory PaddingInline.rem(num value) =>
      PaddingInline._('${_cssNumber(value, min: 0)}rem');

  factory PaddingInline.vw(num value) =>
      PaddingInline._('${_cssNumber(value, min: 0)}vw');

  factory PaddingInline.vh(num value) =>
      PaddingInline._('${_cssNumber(value, min: 0)}vh');

  factory PaddingInline.dvw(num value) =>
      PaddingInline._('${_cssNumber(value, min: 0)}dvw');

  factory PaddingInline.dvh(num value) =>
      PaddingInline._('${_cssNumber(value, min: 0)}dvh');

  factory PaddingInline.vmin(num value) =>
      PaddingInline._('${_cssNumber(value, min: 0)}vmin');

  factory PaddingInline.vmax(num value) =>
      PaddingInline._('${_cssNumber(value, min: 0)}vmax');

  factory PaddingInline.ch(num value) =>
      PaddingInline._('${_cssNumber(value, min: 0)}ch');

  factory PaddingInline.pt(num value) =>
      PaddingInline._('${_cssNumber(value, min: 0)}pt');

  factory PaddingInline.pair(num start, num end) => PaddingInline._(
    '${_cssNumber(start, min: 0)}px ${_cssNumber(end, min: 0)}px',
  );
}
