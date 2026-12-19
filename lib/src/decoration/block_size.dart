part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `block-size` style property.
///
/// [🇹🇷] `block-size` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `block-size` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(blockSize: BlockSize.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class BlockSize extends PageDecorationValue {
  const BlockSize._(super.value) : super._();
  static const auto = BlockSize._('auto');
  static const minContent = BlockSize._('min-content');
  static const maxContent = BlockSize._('max-content');
  static const fitContent = BlockSize._('fit-content');
  static const stretch = BlockSize._('stretch');
  static const intrinsic = BlockSize._('intrinsic');
  static const minIntrinsic = BlockSize._('min-intrinsic');
  static const inherit = BlockSize._('inherit');
  static const initial = BlockSize._('initial');
  static const unset = BlockSize._('unset');
  static const revert = BlockSize._('revert');
  static const revertLayer = BlockSize._('revert-layer');

  factory BlockSize.px(num value) =>
      BlockSize._('${_cssNumber(value, min: 0)}px');
  factory BlockSize.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      BlockSize.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory BlockSize.percent(num value) =>
      BlockSize._('${_cssNumber(value, min: 0)}%');

  factory BlockSize.em(num value) =>
      BlockSize._('${_cssNumber(value, min: 0)}em');

  factory BlockSize.rem(num value) =>
      BlockSize._('${_cssNumber(value, min: 0)}rem');

  factory BlockSize.vw(num value) =>
      BlockSize._('${_cssNumber(value, min: 0)}vw');

  factory BlockSize.vh(num value) =>
      BlockSize._('${_cssNumber(value, min: 0)}vh');

  factory BlockSize.dvw(num value) =>
      BlockSize._('${_cssNumber(value, min: 0)}dvw');

  factory BlockSize.dvh(num value) =>
      BlockSize._('${_cssNumber(value, min: 0)}dvh');

  factory BlockSize.vmin(num value) =>
      BlockSize._('${_cssNumber(value, min: 0)}vmin');

  factory BlockSize.vmax(num value) =>
      BlockSize._('${_cssNumber(value, min: 0)}vmax');

  factory BlockSize.ch(num value) =>
      BlockSize._('${_cssNumber(value, min: 0)}ch');

  factory BlockSize.pt(num value) =>
      BlockSize._('${_cssNumber(value, min: 0)}pt');
}
