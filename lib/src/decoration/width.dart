part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `width` style property.
///
/// [🇹🇷] `width` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `width` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(width: Width.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Width extends PageDecorationValue {
  const Width._(super.value) : super._();
  static const auto = Width._('auto');
  static const minContent = Width._('min-content');
  static const maxContent = Width._('max-content');
  static const fitContent = Width._('fit-content');
  static const stretch = Width._('stretch');
  static const intrinsic = Width._('intrinsic');
  static const minIntrinsic = Width._('min-intrinsic');
  static const inherit = Width._('inherit');
  static const initial = Width._('initial');
  static const unset = Width._('unset');
  static const revert = Width._('revert');
  static const revertLayer = Width._('revert-layer');

  factory Width.px(num value) => Width._('${_cssNumber(value, min: 0)}px');
  factory Width.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      Width.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory Width.percent(num value) => Width._('${_cssNumber(value, min: 0)}%');

  factory Width.em(num value) => Width._('${_cssNumber(value, min: 0)}em');

  factory Width.rem(num value) => Width._('${_cssNumber(value, min: 0)}rem');

  factory Width.vw(num value) => Width._('${_cssNumber(value, min: 0)}vw');

  factory Width.vh(num value) => Width._('${_cssNumber(value, min: 0)}vh');

  factory Width.dvw(num value) => Width._('${_cssNumber(value, min: 0)}dvw');

  factory Width.dvh(num value) => Width._('${_cssNumber(value, min: 0)}dvh');

  factory Width.vmin(num value) => Width._('${_cssNumber(value, min: 0)}vmin');

  factory Width.vmax(num value) => Width._('${_cssNumber(value, min: 0)}vmax');

  factory Width.ch(num value) => Width._('${_cssNumber(value, min: 0)}ch');

  factory Width.pt(num value) => Width._('${_cssNumber(value, min: 0)}pt');
}
