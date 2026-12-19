part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `contain-intrinsic-height` style property.
///
/// [🇹🇷] `contain-intrinsic-height` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `contain-intrinsic-height` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(containIntrinsicHeight: ContainIntrinsicHeight.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ContainIntrinsicHeight extends PageDecorationValue {
  const ContainIntrinsicHeight._(super.value) : super._();
  static const none = ContainIntrinsicHeight._('none');
  static const inherit = ContainIntrinsicHeight._('inherit');
  static const initial = ContainIntrinsicHeight._('initial');
  static const unset = ContainIntrinsicHeight._('unset');
  static const revert = ContainIntrinsicHeight._('revert');
  static const revertLayer = ContainIntrinsicHeight._('revert-layer');

  factory ContainIntrinsicHeight.px(num value) =>
      ContainIntrinsicHeight._('${_cssNumber(value)}px');
  factory ContainIntrinsicHeight.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ContainIntrinsicHeight.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ContainIntrinsicHeight.em(num value) =>
      ContainIntrinsicHeight._('${_cssNumber(value)}em');

  factory ContainIntrinsicHeight.rem(num value) =>
      ContainIntrinsicHeight._('${_cssNumber(value)}rem');

  factory ContainIntrinsicHeight.vw(num value) =>
      ContainIntrinsicHeight._('${_cssNumber(value)}vw');

  factory ContainIntrinsicHeight.vh(num value) =>
      ContainIntrinsicHeight._('${_cssNumber(value)}vh');

  factory ContainIntrinsicHeight.dvw(num value) =>
      ContainIntrinsicHeight._('${_cssNumber(value)}dvw');

  factory ContainIntrinsicHeight.dvh(num value) =>
      ContainIntrinsicHeight._('${_cssNumber(value)}dvh');

  factory ContainIntrinsicHeight.vmin(num value) =>
      ContainIntrinsicHeight._('${_cssNumber(value)}vmin');

  factory ContainIntrinsicHeight.vmax(num value) =>
      ContainIntrinsicHeight._('${_cssNumber(value)}vmax');

  factory ContainIntrinsicHeight.ch(num value) =>
      ContainIntrinsicHeight._('${_cssNumber(value)}ch');

  factory ContainIntrinsicHeight.pt(num value) =>
      ContainIntrinsicHeight._('${_cssNumber(value)}pt');
}
