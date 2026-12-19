part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `left` style property.
///
/// [🇹🇷] `left` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `left` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(left: Left.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Left extends PageDecorationValue {
  const Left._(super.value) : super._();
  static const auto = Left._('auto');
  static const inherit = Left._('inherit');
  static const initial = Left._('initial');
  static const unset = Left._('unset');
  static const revert = Left._('revert');
  static const revertLayer = Left._('revert-layer');

  factory Left.px(num value) => Left._('${_cssNumber(value)}px');
  factory Left.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      Left.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory Left.percent(num value) => Left._('${_cssNumber(value)}%');

  factory Left.em(num value) => Left._('${_cssNumber(value)}em');

  factory Left.rem(num value) => Left._('${_cssNumber(value)}rem');

  factory Left.vw(num value) => Left._('${_cssNumber(value)}vw');

  factory Left.vh(num value) => Left._('${_cssNumber(value)}vh');

  factory Left.dvw(num value) => Left._('${_cssNumber(value)}dvw');

  factory Left.dvh(num value) => Left._('${_cssNumber(value)}dvh');

  factory Left.vmin(num value) => Left._('${_cssNumber(value)}vmin');

  factory Left.vmax(num value) => Left._('${_cssNumber(value)}vmax');

  factory Left.ch(num value) => Left._('${_cssNumber(value)}ch');

  factory Left.pt(num value) => Left._('${_cssNumber(value)}pt');
}
