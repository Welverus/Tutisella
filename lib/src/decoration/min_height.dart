part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `min-height` style property.
///
/// [🇹🇷] `min-height` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `min-height` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(minHeight: MinHeight.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MinHeight extends PageDecorationValue {
  const MinHeight._(super.value) : super._();
  static const auto = MinHeight._('auto');
  static const minContent = MinHeight._('min-content');
  static const maxContent = MinHeight._('max-content');
  static const fitContent = MinHeight._('fit-content');
  static const stretch = MinHeight._('stretch');
  static const intrinsic = MinHeight._('intrinsic');
  static const minIntrinsic = MinHeight._('min-intrinsic');
  static const inherit = MinHeight._('inherit');
  static const initial = MinHeight._('initial');
  static const unset = MinHeight._('unset');
  static const revert = MinHeight._('revert');
  static const revertLayer = MinHeight._('revert-layer');

  factory MinHeight.px(num value) =>
      MinHeight._('${_cssNumber(value, min: 0)}px');
  factory MinHeight.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      MinHeight.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory MinHeight.percent(num value) =>
      MinHeight._('${_cssNumber(value, min: 0)}%');

  factory MinHeight.em(num value) =>
      MinHeight._('${_cssNumber(value, min: 0)}em');

  factory MinHeight.rem(num value) =>
      MinHeight._('${_cssNumber(value, min: 0)}rem');

  factory MinHeight.vw(num value) =>
      MinHeight._('${_cssNumber(value, min: 0)}vw');

  factory MinHeight.vh(num value) =>
      MinHeight._('${_cssNumber(value, min: 0)}vh');

  factory MinHeight.dvw(num value) =>
      MinHeight._('${_cssNumber(value, min: 0)}dvw');

  factory MinHeight.dvh(num value) =>
      MinHeight._('${_cssNumber(value, min: 0)}dvh');

  factory MinHeight.vmin(num value) =>
      MinHeight._('${_cssNumber(value, min: 0)}vmin');

  factory MinHeight.vmax(num value) =>
      MinHeight._('${_cssNumber(value, min: 0)}vmax');

  factory MinHeight.ch(num value) =>
      MinHeight._('${_cssNumber(value, min: 0)}ch');

  factory MinHeight.pt(num value) =>
      MinHeight._('${_cssNumber(value, min: 0)}pt');
}
