part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `contain-intrinsic-size` style property.
///
/// [🇹🇷] `contain-intrinsic-size` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `contain-intrinsic-size` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(containIntrinsicSize: ContainIntrinsicSize.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ContainIntrinsicSize extends PageDecorationValue {
  const ContainIntrinsicSize._(super.value) : super._();
  static const none = ContainIntrinsicSize._('none');
  static const inherit = ContainIntrinsicSize._('inherit');
  static const initial = ContainIntrinsicSize._('initial');
  static const unset = ContainIntrinsicSize._('unset');
  static const revert = ContainIntrinsicSize._('revert');
  static const revertLayer = ContainIntrinsicSize._('revert-layer');

  factory ContainIntrinsicSize.px(num value) =>
      ContainIntrinsicSize._('${_cssNumber(value)}px');
  factory ContainIntrinsicSize.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ContainIntrinsicSize.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ContainIntrinsicSize.em(num value) =>
      ContainIntrinsicSize._('${_cssNumber(value)}em');

  factory ContainIntrinsicSize.rem(num value) =>
      ContainIntrinsicSize._('${_cssNumber(value)}rem');

  factory ContainIntrinsicSize.vw(num value) =>
      ContainIntrinsicSize._('${_cssNumber(value)}vw');

  factory ContainIntrinsicSize.vh(num value) =>
      ContainIntrinsicSize._('${_cssNumber(value)}vh');

  factory ContainIntrinsicSize.dvw(num value) =>
      ContainIntrinsicSize._('${_cssNumber(value)}dvw');

  factory ContainIntrinsicSize.dvh(num value) =>
      ContainIntrinsicSize._('${_cssNumber(value)}dvh');

  factory ContainIntrinsicSize.vmin(num value) =>
      ContainIntrinsicSize._('${_cssNumber(value)}vmin');

  factory ContainIntrinsicSize.vmax(num value) =>
      ContainIntrinsicSize._('${_cssNumber(value)}vmax');

  factory ContainIntrinsicSize.ch(num value) =>
      ContainIntrinsicSize._('${_cssNumber(value)}ch');

  factory ContainIntrinsicSize.pt(num value) =>
      ContainIntrinsicSize._('${_cssNumber(value)}pt');
}
