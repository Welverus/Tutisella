part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `max-block-size` style property.
///
/// [🇹🇷] `max-block-size` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `max-block-size` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(maxBlockSize: MaxBlockSize.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MaxBlockSize extends PageDecorationValue {
  const MaxBlockSize._(super.value) : super._();
  static const none = MaxBlockSize._('none');
  static const minContent = MaxBlockSize._('min-content');
  static const maxContent = MaxBlockSize._('max-content');
  static const fitContent = MaxBlockSize._('fit-content');
  static const stretch = MaxBlockSize._('stretch');
  static const intrinsic = MaxBlockSize._('intrinsic');
  static const minIntrinsic = MaxBlockSize._('min-intrinsic');
  static const inherit = MaxBlockSize._('inherit');
  static const initial = MaxBlockSize._('initial');
  static const unset = MaxBlockSize._('unset');
  static const revert = MaxBlockSize._('revert');
  static const revertLayer = MaxBlockSize._('revert-layer');

  factory MaxBlockSize.px(num value) =>
      MaxBlockSize._('${_cssNumber(value, min: 0)}px');
  factory MaxBlockSize.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      MaxBlockSize.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory MaxBlockSize.percent(num value) =>
      MaxBlockSize._('${_cssNumber(value, min: 0)}%');

  factory MaxBlockSize.em(num value) =>
      MaxBlockSize._('${_cssNumber(value, min: 0)}em');

  factory MaxBlockSize.rem(num value) =>
      MaxBlockSize._('${_cssNumber(value, min: 0)}rem');

  factory MaxBlockSize.vw(num value) =>
      MaxBlockSize._('${_cssNumber(value, min: 0)}vw');

  factory MaxBlockSize.vh(num value) =>
      MaxBlockSize._('${_cssNumber(value, min: 0)}vh');

  factory MaxBlockSize.dvw(num value) =>
      MaxBlockSize._('${_cssNumber(value, min: 0)}dvw');

  factory MaxBlockSize.dvh(num value) =>
      MaxBlockSize._('${_cssNumber(value, min: 0)}dvh');

  factory MaxBlockSize.vmin(num value) =>
      MaxBlockSize._('${_cssNumber(value, min: 0)}vmin');

  factory MaxBlockSize.vmax(num value) =>
      MaxBlockSize._('${_cssNumber(value, min: 0)}vmax');

  factory MaxBlockSize.ch(num value) =>
      MaxBlockSize._('${_cssNumber(value, min: 0)}ch');

  factory MaxBlockSize.pt(num value) =>
      MaxBlockSize._('${_cssNumber(value, min: 0)}pt');
}
