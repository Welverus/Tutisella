part of '../decoration.dart';

/// [🇬🇧] Typed CSS value for the `scroll-margin-bottom` style property.
///
/// [🇹🇷] `scroll-margin-bottom` CSS stil özelliği için tipli değer sınıfıdır.
///
/// [🇮🇳] `scroll-margin-bottom` CSS स्टाइल गुण के लिए टाइप किया गया मान वर्ग है।
///
/// Example:
/// ```dart
/// Decoration(scrollMarginBottom: ScrollMarginBottom.px(16))
/// ```
///
/// Reference: https://github.com/Welverus/Tutisella
final class ScrollMarginBottom extends PageDecorationValue {
  const ScrollMarginBottom._(super.value) : super._();
  static const inherit = ScrollMarginBottom._('inherit');
  static const initial = ScrollMarginBottom._('initial');
  static const unset = ScrollMarginBottom._('unset');
  static const revert = ScrollMarginBottom._('revert');
  static const revertLayer = ScrollMarginBottom._('revert-layer');

  factory ScrollMarginBottom.px(num value) =>
      ScrollMarginBottom._('${_cssNumber(value)}px');
  factory ScrollMarginBottom.pxResponsive({num? isDesktop, num? isTablet, num? isMobile}) =>
      ScrollMarginBottom.px(_cssResponsivePx(isDesktop: isDesktop, isTablet: isTablet, isMobile: isMobile));

  factory ScrollMarginBottom.em(num value) =>
      ScrollMarginBottom._('${_cssNumber(value)}em');

  factory ScrollMarginBottom.rem(num value) =>
      ScrollMarginBottom._('${_cssNumber(value)}rem');

  factory ScrollMarginBottom.vw(num value) =>
      ScrollMarginBottom._('${_cssNumber(value)}vw');

  factory ScrollMarginBottom.vh(num value) =>
      ScrollMarginBottom._('${_cssNumber(value)}vh');

  factory ScrollMarginBottom.dvw(num value) =>
      ScrollMarginBottom._('${_cssNumber(value)}dvw');

  factory ScrollMarginBottom.dvh(num value) =>
      ScrollMarginBottom._('${_cssNumber(value)}dvh');

  factory ScrollMarginBottom.vmin(num value) =>
      ScrollMarginBottom._('${_cssNumber(value)}vmin');

  factory ScrollMarginBottom.vmax(num value) =>
      ScrollMarginBottom._('${_cssNumber(value)}vmax');

  factory ScrollMarginBottom.ch(num value) =>
      ScrollMarginBottom._('${_cssNumber(value)}ch');

  factory ScrollMarginBottom.pt(num value) =>
      ScrollMarginBottom._('${_cssNumber(value)}pt');
}
