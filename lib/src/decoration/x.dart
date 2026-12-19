part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `x` style property.
///
/// [🇹🇷] `x` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `x` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(x: X.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class X extends PageDecorationValue {
  const X._(super.value) : super._();
  static const inherit = X._('inherit');
  static const initial = X._('initial');
  static const unset = X._('unset');
  static const revert = X._('revert');
  static const revertLayer = X._('revert-layer');

  factory X.px(num value) => X._('${_cssNumber(value)}px');
  factory X.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      X.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory X.percent(num value) => X._('${_cssNumber(value)}%');

  factory X.em(num value) => X._('${_cssNumber(value)}em');

  factory X.rem(num value) => X._('${_cssNumber(value)}rem');

  factory X.vw(num value) => X._('${_cssNumber(value)}vw');

  factory X.vh(num value) => X._('${_cssNumber(value)}vh');

  factory X.dvw(num value) => X._('${_cssNumber(value)}dvw');

  factory X.dvh(num value) => X._('${_cssNumber(value)}dvh');

  factory X.vmin(num value) => X._('${_cssNumber(value)}vmin');

  factory X.vmax(num value) => X._('${_cssNumber(value)}vmax');

  factory X.ch(num value) => X._('${_cssNumber(value)}ch');

  factory X.pt(num value) => X._('${_cssNumber(value)}pt');
}
