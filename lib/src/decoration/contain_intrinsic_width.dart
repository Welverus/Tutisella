part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `contain-intrinsic-width` style property.
///
/// [🇹🇷] `contain-intrinsic-width` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `contain-intrinsic-width` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(containIntrinsicWidth: ContainIntrinsicWidth.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ContainIntrinsicWidth extends PageDecorationValue {
  const ContainIntrinsicWidth._(super.value) : super._();
  static const none = ContainIntrinsicWidth._('none');
  static const inherit = ContainIntrinsicWidth._('inherit');
  static const initial = ContainIntrinsicWidth._('initial');
  static const unset = ContainIntrinsicWidth._('unset');
  static const revert = ContainIntrinsicWidth._('revert');
  static const revertLayer = ContainIntrinsicWidth._('revert-layer');

  factory ContainIntrinsicWidth.px(num value) =>
      ContainIntrinsicWidth._('${_cssNumber(value)}px');
  factory ContainIntrinsicWidth.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ContainIntrinsicWidth.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ContainIntrinsicWidth.em(num value) =>
      ContainIntrinsicWidth._('${_cssNumber(value)}em');

  factory ContainIntrinsicWidth.rem(num value) =>
      ContainIntrinsicWidth._('${_cssNumber(value)}rem');

  factory ContainIntrinsicWidth.vw(num value) =>
      ContainIntrinsicWidth._('${_cssNumber(value)}vw');

  factory ContainIntrinsicWidth.vh(num value) =>
      ContainIntrinsicWidth._('${_cssNumber(value)}vh');

  factory ContainIntrinsicWidth.dvw(num value) =>
      ContainIntrinsicWidth._('${_cssNumber(value)}dvw');

  factory ContainIntrinsicWidth.dvh(num value) =>
      ContainIntrinsicWidth._('${_cssNumber(value)}dvh');

  factory ContainIntrinsicWidth.vmin(num value) =>
      ContainIntrinsicWidth._('${_cssNumber(value)}vmin');

  factory ContainIntrinsicWidth.vmax(num value) =>
      ContainIntrinsicWidth._('${_cssNumber(value)}vmax');

  factory ContainIntrinsicWidth.ch(num value) =>
      ContainIntrinsicWidth._('${_cssNumber(value)}ch');

  factory ContainIntrinsicWidth.pt(num value) =>
      ContainIntrinsicWidth._('${_cssNumber(value)}pt');
}
