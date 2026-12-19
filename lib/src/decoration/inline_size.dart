part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `inline-size` style property.
///
/// [🇹🇷] `inline-size` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `inline-size` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(inlineSize: InlineSize.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class InlineSize extends PageDecorationValue {
  const InlineSize._(super.value) : super._();
  static const auto = InlineSize._('auto');
  static const minContent = InlineSize._('min-content');
  static const maxContent = InlineSize._('max-content');
  static const fitContent = InlineSize._('fit-content');
  static const stretch = InlineSize._('stretch');
  static const intrinsic = InlineSize._('intrinsic');
  static const minIntrinsic = InlineSize._('min-intrinsic');
  static const inherit = InlineSize._('inherit');
  static const initial = InlineSize._('initial');
  static const unset = InlineSize._('unset');
  static const revert = InlineSize._('revert');
  static const revertLayer = InlineSize._('revert-layer');

  factory InlineSize.px(num value) =>
      InlineSize._('${_cssNumber(value, min: 0)}px');
  factory InlineSize.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      InlineSize.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory InlineSize.percent(num value) =>
      InlineSize._('${_cssNumber(value, min: 0)}%');

  factory InlineSize.em(num value) =>
      InlineSize._('${_cssNumber(value, min: 0)}em');

  factory InlineSize.rem(num value) =>
      InlineSize._('${_cssNumber(value, min: 0)}rem');

  factory InlineSize.vw(num value) =>
      InlineSize._('${_cssNumber(value, min: 0)}vw');

  factory InlineSize.vh(num value) =>
      InlineSize._('${_cssNumber(value, min: 0)}vh');

  factory InlineSize.dvw(num value) =>
      InlineSize._('${_cssNumber(value, min: 0)}dvw');

  factory InlineSize.dvh(num value) =>
      InlineSize._('${_cssNumber(value, min: 0)}dvh');

  factory InlineSize.vmin(num value) =>
      InlineSize._('${_cssNumber(value, min: 0)}vmin');

  factory InlineSize.vmax(num value) =>
      InlineSize._('${_cssNumber(value, min: 0)}vmax');

  factory InlineSize.ch(num value) =>
      InlineSize._('${_cssNumber(value, min: 0)}ch');

  factory InlineSize.pt(num value) =>
      InlineSize._('${_cssNumber(value, min: 0)}pt');
}
