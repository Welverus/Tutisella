part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `min-block-size` style property.
///
/// [🇹🇷] `min-block-size` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `min-block-size` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(minBlockSize: MinBlockSize.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MinBlockSize extends PageDecorationValue {
  const MinBlockSize._(super.value) : super._();
  static const auto = MinBlockSize._('auto');
  static const minContent = MinBlockSize._('min-content');
  static const maxContent = MinBlockSize._('max-content');
  static const fitContent = MinBlockSize._('fit-content');
  static const stretch = MinBlockSize._('stretch');
  static const intrinsic = MinBlockSize._('intrinsic');
  static const minIntrinsic = MinBlockSize._('min-intrinsic');
  static const inherit = MinBlockSize._('inherit');
  static const initial = MinBlockSize._('initial');
  static const unset = MinBlockSize._('unset');
  static const revert = MinBlockSize._('revert');
  static const revertLayer = MinBlockSize._('revert-layer');

  factory MinBlockSize.px(num value) =>
      MinBlockSize._('${_cssNumber(value, min: 0)}px');
  factory MinBlockSize.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      MinBlockSize.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory MinBlockSize.percent(num value) =>
      MinBlockSize._('${_cssNumber(value, min: 0)}%');

  factory MinBlockSize.em(num value) =>
      MinBlockSize._('${_cssNumber(value, min: 0)}em');

  factory MinBlockSize.rem(num value) =>
      MinBlockSize._('${_cssNumber(value, min: 0)}rem');

  factory MinBlockSize.vw(num value) =>
      MinBlockSize._('${_cssNumber(value, min: 0)}vw');

  factory MinBlockSize.vh(num value) =>
      MinBlockSize._('${_cssNumber(value, min: 0)}vh');

  factory MinBlockSize.dvw(num value) =>
      MinBlockSize._('${_cssNumber(value, min: 0)}dvw');

  factory MinBlockSize.dvh(num value) =>
      MinBlockSize._('${_cssNumber(value, min: 0)}dvh');

  factory MinBlockSize.vmin(num value) =>
      MinBlockSize._('${_cssNumber(value, min: 0)}vmin');

  factory MinBlockSize.vmax(num value) =>
      MinBlockSize._('${_cssNumber(value, min: 0)}vmax');

  factory MinBlockSize.ch(num value) =>
      MinBlockSize._('${_cssNumber(value, min: 0)}ch');

  factory MinBlockSize.pt(num value) =>
      MinBlockSize._('${_cssNumber(value, min: 0)}pt');
}
