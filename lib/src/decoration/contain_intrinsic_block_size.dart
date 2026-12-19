part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `contain-intrinsic-block-size` style property.
///
/// [🇹🇷] `contain-intrinsic-block-size` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `contain-intrinsic-block-size` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(containIntrinsicBlockSize: ContainIntrinsicBlockSize.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ContainIntrinsicBlockSize extends PageDecorationValue {
  const ContainIntrinsicBlockSize._(super.value) : super._();
  static const none = ContainIntrinsicBlockSize._('none');
  static const inherit = ContainIntrinsicBlockSize._('inherit');
  static const initial = ContainIntrinsicBlockSize._('initial');
  static const unset = ContainIntrinsicBlockSize._('unset');
  static const revert = ContainIntrinsicBlockSize._('revert');
  static const revertLayer = ContainIntrinsicBlockSize._('revert-layer');

  factory ContainIntrinsicBlockSize.px(num value) =>
      ContainIntrinsicBlockSize._('${_cssNumber(value)}px');
  factory ContainIntrinsicBlockSize.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ContainIntrinsicBlockSize.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ContainIntrinsicBlockSize.em(num value) =>
      ContainIntrinsicBlockSize._('${_cssNumber(value)}em');

  factory ContainIntrinsicBlockSize.rem(num value) =>
      ContainIntrinsicBlockSize._('${_cssNumber(value)}rem');

  factory ContainIntrinsicBlockSize.vw(num value) =>
      ContainIntrinsicBlockSize._('${_cssNumber(value)}vw');

  factory ContainIntrinsicBlockSize.vh(num value) =>
      ContainIntrinsicBlockSize._('${_cssNumber(value)}vh');

  factory ContainIntrinsicBlockSize.dvw(num value) =>
      ContainIntrinsicBlockSize._('${_cssNumber(value)}dvw');

  factory ContainIntrinsicBlockSize.dvh(num value) =>
      ContainIntrinsicBlockSize._('${_cssNumber(value)}dvh');

  factory ContainIntrinsicBlockSize.vmin(num value) =>
      ContainIntrinsicBlockSize._('${_cssNumber(value)}vmin');

  factory ContainIntrinsicBlockSize.vmax(num value) =>
      ContainIntrinsicBlockSize._('${_cssNumber(value)}vmax');

  factory ContainIntrinsicBlockSize.ch(num value) =>
      ContainIntrinsicBlockSize._('${_cssNumber(value)}ch');

  factory ContainIntrinsicBlockSize.pt(num value) =>
      ContainIntrinsicBlockSize._('${_cssNumber(value)}pt');
}
