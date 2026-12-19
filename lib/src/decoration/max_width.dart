part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `max-width` style property.
///
/// [🇹🇷] `max-width` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `max-width` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(maxWidth: MaxWidth.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MaxWidth extends PageDecorationValue {
  const MaxWidth._(super.value) : super._();
  static const none = MaxWidth._('none');
  static const minContent = MaxWidth._('min-content');
  static const maxContent = MaxWidth._('max-content');
  static const fitContent = MaxWidth._('fit-content');
  static const stretch = MaxWidth._('stretch');
  static const intrinsic = MaxWidth._('intrinsic');
  static const minIntrinsic = MaxWidth._('min-intrinsic');
  static const inherit = MaxWidth._('inherit');
  static const initial = MaxWidth._('initial');
  static const unset = MaxWidth._('unset');
  static const revert = MaxWidth._('revert');
  static const revertLayer = MaxWidth._('revert-layer');

  factory MaxWidth.px(num value) =>
      MaxWidth._('${_cssNumber(value, min: 0)}px');
  factory MaxWidth.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      MaxWidth.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory MaxWidth.percent(num value) =>
      MaxWidth._('${_cssNumber(value, min: 0)}%');

  factory MaxWidth.em(num value) =>
      MaxWidth._('${_cssNumber(value, min: 0)}em');

  factory MaxWidth.rem(num value) =>
      MaxWidth._('${_cssNumber(value, min: 0)}rem');

  factory MaxWidth.vw(num value) =>
      MaxWidth._('${_cssNumber(value, min: 0)}vw');

  factory MaxWidth.vh(num value) =>
      MaxWidth._('${_cssNumber(value, min: 0)}vh');

  factory MaxWidth.dvw(num value) =>
      MaxWidth._('${_cssNumber(value, min: 0)}dvw');

  factory MaxWidth.dvh(num value) =>
      MaxWidth._('${_cssNumber(value, min: 0)}dvh');

  factory MaxWidth.vmin(num value) =>
      MaxWidth._('${_cssNumber(value, min: 0)}vmin');

  factory MaxWidth.vmax(num value) =>
      MaxWidth._('${_cssNumber(value, min: 0)}vmax');

  factory MaxWidth.ch(num value) =>
      MaxWidth._('${_cssNumber(value, min: 0)}ch');

  factory MaxWidth.pt(num value) =>
      MaxWidth._('${_cssNumber(value, min: 0)}pt');
}
