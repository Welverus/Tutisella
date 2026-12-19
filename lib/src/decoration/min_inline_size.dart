part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `min-inline-size` style property.
///
/// [🇹🇷] `min-inline-size` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `min-inline-size` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(minInlineSize: MinInlineSize.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MinInlineSize extends PageDecorationValue {
  const MinInlineSize._(super.value) : super._();
  static const auto = MinInlineSize._('auto');
  static const minContent = MinInlineSize._('min-content');
  static const maxContent = MinInlineSize._('max-content');
  static const fitContent = MinInlineSize._('fit-content');
  static const stretch = MinInlineSize._('stretch');
  static const intrinsic = MinInlineSize._('intrinsic');
  static const minIntrinsic = MinInlineSize._('min-intrinsic');
  static const inherit = MinInlineSize._('inherit');
  static const initial = MinInlineSize._('initial');
  static const unset = MinInlineSize._('unset');
  static const revert = MinInlineSize._('revert');
  static const revertLayer = MinInlineSize._('revert-layer');

  factory MinInlineSize.px(num value) =>
      MinInlineSize._('${_cssNumber(value, min: 0)}px');
  factory MinInlineSize.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      MinInlineSize.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory MinInlineSize.percent(num value) =>
      MinInlineSize._('${_cssNumber(value, min: 0)}%');

  factory MinInlineSize.em(num value) =>
      MinInlineSize._('${_cssNumber(value, min: 0)}em');

  factory MinInlineSize.rem(num value) =>
      MinInlineSize._('${_cssNumber(value, min: 0)}rem');

  factory MinInlineSize.vw(num value) =>
      MinInlineSize._('${_cssNumber(value, min: 0)}vw');

  factory MinInlineSize.vh(num value) =>
      MinInlineSize._('${_cssNumber(value, min: 0)}vh');

  factory MinInlineSize.dvw(num value) =>
      MinInlineSize._('${_cssNumber(value, min: 0)}dvw');

  factory MinInlineSize.dvh(num value) =>
      MinInlineSize._('${_cssNumber(value, min: 0)}dvh');

  factory MinInlineSize.vmin(num value) =>
      MinInlineSize._('${_cssNumber(value, min: 0)}vmin');

  factory MinInlineSize.vmax(num value) =>
      MinInlineSize._('${_cssNumber(value, min: 0)}vmax');

  factory MinInlineSize.ch(num value) =>
      MinInlineSize._('${_cssNumber(value, min: 0)}ch');

  factory MinInlineSize.pt(num value) =>
      MinInlineSize._('${_cssNumber(value, min: 0)}pt');
}
