part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `max-height` style property.
///
/// [🇹🇷] `max-height` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `max-height` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(maxHeight: MaxHeight.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MaxHeight extends PageDecorationValue {
  const MaxHeight._(super.value) : super._();
  static const none = MaxHeight._('none');
  static const minContent = MaxHeight._('min-content');
  static const maxContent = MaxHeight._('max-content');
  static const fitContent = MaxHeight._('fit-content');
  static const stretch = MaxHeight._('stretch');
  static const intrinsic = MaxHeight._('intrinsic');
  static const minIntrinsic = MaxHeight._('min-intrinsic');
  static const inherit = MaxHeight._('inherit');
  static const initial = MaxHeight._('initial');
  static const unset = MaxHeight._('unset');
  static const revert = MaxHeight._('revert');
  static const revertLayer = MaxHeight._('revert-layer');

  factory MaxHeight.px(num value) =>
      MaxHeight._('${_cssNumber(value, min: 0)}px');
  factory MaxHeight.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      MaxHeight.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory MaxHeight.percent(num value) =>
      MaxHeight._('${_cssNumber(value, min: 0)}%');

  factory MaxHeight.em(num value) =>
      MaxHeight._('${_cssNumber(value, min: 0)}em');

  factory MaxHeight.rem(num value) =>
      MaxHeight._('${_cssNumber(value, min: 0)}rem');

  factory MaxHeight.vw(num value) =>
      MaxHeight._('${_cssNumber(value, min: 0)}vw');

  factory MaxHeight.vh(num value) =>
      MaxHeight._('${_cssNumber(value, min: 0)}vh');

  factory MaxHeight.dvw(num value) =>
      MaxHeight._('${_cssNumber(value, min: 0)}dvw');

  factory MaxHeight.dvh(num value) =>
      MaxHeight._('${_cssNumber(value, min: 0)}dvh');

  factory MaxHeight.vmin(num value) =>
      MaxHeight._('${_cssNumber(value, min: 0)}vmin');

  factory MaxHeight.vmax(num value) =>
      MaxHeight._('${_cssNumber(value, min: 0)}vmax');

  factory MaxHeight.ch(num value) =>
      MaxHeight._('${_cssNumber(value, min: 0)}ch');

  factory MaxHeight.pt(num value) =>
      MaxHeight._('${_cssNumber(value, min: 0)}pt');
}
