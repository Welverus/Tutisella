part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `top` style property.
///
/// [🇹🇷] `top` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `top` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(top: Top.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class Top extends PageDecorationValue {
  const Top._(super.value) : super._();
  static const auto = Top._('auto');
  static const inherit = Top._('inherit');
  static const initial = Top._('initial');
  static const unset = Top._('unset');
  static const revert = Top._('revert');
  static const revertLayer = Top._('revert-layer');

  factory Top.px(num value) => Top._('${_cssNumber(value)}px');
  factory Top.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      Top.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory Top.percent(num value) => Top._('${_cssNumber(value)}%');

  factory Top.em(num value) => Top._('${_cssNumber(value)}em');

  factory Top.rem(num value) => Top._('${_cssNumber(value)}rem');

  factory Top.vw(num value) => Top._('${_cssNumber(value)}vw');

  factory Top.vh(num value) => Top._('${_cssNumber(value)}vh');

  factory Top.dvw(num value) => Top._('${_cssNumber(value)}dvw');

  factory Top.dvh(num value) => Top._('${_cssNumber(value)}dvh');

  factory Top.vmin(num value) => Top._('${_cssNumber(value)}vmin');

  factory Top.vmax(num value) => Top._('${_cssNumber(value)}vmax');

  factory Top.ch(num value) => Top._('${_cssNumber(value)}ch');

  factory Top.pt(num value) => Top._('${_cssNumber(value)}pt');
}
