part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `min-width` style property.
///
/// [🇹🇷] `min-width` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `min-width` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(minWidth: MinWidth.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MinWidth extends PageDecorationValue {
  const MinWidth._(super.value) : super._();
  static const auto = MinWidth._('auto');
  static const minContent = MinWidth._('min-content');
  static const maxContent = MinWidth._('max-content');
  static const fitContent = MinWidth._('fit-content');
  static const stretch = MinWidth._('stretch');
  static const intrinsic = MinWidth._('intrinsic');
  static const minIntrinsic = MinWidth._('min-intrinsic');
  static const inherit = MinWidth._('inherit');
  static const initial = MinWidth._('initial');
  static const unset = MinWidth._('unset');
  static const revert = MinWidth._('revert');
  static const revertLayer = MinWidth._('revert-layer');

  factory MinWidth.px(num value) =>
      MinWidth._('${_cssNumber(value, min: 0)}px');
  factory MinWidth.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      MinWidth.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory MinWidth.percent(num value) =>
      MinWidth._('${_cssNumber(value, min: 0)}%');

  factory MinWidth.em(num value) =>
      MinWidth._('${_cssNumber(value, min: 0)}em');

  factory MinWidth.rem(num value) =>
      MinWidth._('${_cssNumber(value, min: 0)}rem');

  factory MinWidth.vw(num value) =>
      MinWidth._('${_cssNumber(value, min: 0)}vw');

  factory MinWidth.vh(num value) =>
      MinWidth._('${_cssNumber(value, min: 0)}vh');

  factory MinWidth.dvw(num value) =>
      MinWidth._('${_cssNumber(value, min: 0)}dvw');

  factory MinWidth.dvh(num value) =>
      MinWidth._('${_cssNumber(value, min: 0)}dvh');

  factory MinWidth.vmin(num value) =>
      MinWidth._('${_cssNumber(value, min: 0)}vmin');

  factory MinWidth.vmax(num value) =>
      MinWidth._('${_cssNumber(value, min: 0)}vmax');

  factory MinWidth.ch(num value) =>
      MinWidth._('${_cssNumber(value, min: 0)}ch');

  factory MinWidth.pt(num value) =>
      MinWidth._('${_cssNumber(value, min: 0)}pt');
}
