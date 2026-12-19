part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `max-inline-size` style property.
///
/// [🇹🇷] `max-inline-size` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `max-inline-size` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(maxInlineSize: MaxInlineSize.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class MaxInlineSize extends PageDecorationValue {
  const MaxInlineSize._(super.value) : super._();
  static const none = MaxInlineSize._('none');
  static const minContent = MaxInlineSize._('min-content');
  static const maxContent = MaxInlineSize._('max-content');
  static const fitContent = MaxInlineSize._('fit-content');
  static const stretch = MaxInlineSize._('stretch');
  static const intrinsic = MaxInlineSize._('intrinsic');
  static const minIntrinsic = MaxInlineSize._('min-intrinsic');
  static const inherit = MaxInlineSize._('inherit');
  static const initial = MaxInlineSize._('initial');
  static const unset = MaxInlineSize._('unset');
  static const revert = MaxInlineSize._('revert');
  static const revertLayer = MaxInlineSize._('revert-layer');

  factory MaxInlineSize.px(num value) =>
      MaxInlineSize._('${_cssNumber(value, min: 0)}px');
  factory MaxInlineSize.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      MaxInlineSize.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory MaxInlineSize.percent(num value) =>
      MaxInlineSize._('${_cssNumber(value, min: 0)}%');

  factory MaxInlineSize.em(num value) =>
      MaxInlineSize._('${_cssNumber(value, min: 0)}em');

  factory MaxInlineSize.rem(num value) =>
      MaxInlineSize._('${_cssNumber(value, min: 0)}rem');

  factory MaxInlineSize.vw(num value) =>
      MaxInlineSize._('${_cssNumber(value, min: 0)}vw');

  factory MaxInlineSize.vh(num value) =>
      MaxInlineSize._('${_cssNumber(value, min: 0)}vh');

  factory MaxInlineSize.dvw(num value) =>
      MaxInlineSize._('${_cssNumber(value, min: 0)}dvw');

  factory MaxInlineSize.dvh(num value) =>
      MaxInlineSize._('${_cssNumber(value, min: 0)}dvh');

  factory MaxInlineSize.vmin(num value) =>
      MaxInlineSize._('${_cssNumber(value, min: 0)}vmin');

  factory MaxInlineSize.vmax(num value) =>
      MaxInlineSize._('${_cssNumber(value, min: 0)}vmax');

  factory MaxInlineSize.ch(num value) =>
      MaxInlineSize._('${_cssNumber(value, min: 0)}ch');

  factory MaxInlineSize.pt(num value) =>
      MaxInlineSize._('${_cssNumber(value, min: 0)}pt');
}
